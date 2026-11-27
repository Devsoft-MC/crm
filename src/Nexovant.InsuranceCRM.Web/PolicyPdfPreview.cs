#if POLICY_PDF_PREVIEW
using System.Text.Encodings.Web;
using System.Text.RegularExpressions;
using Microsoft.AspNetCore.Antiforgery;
using UglyToad.PdfPig;
using UglyToad.PdfPig.DocumentLayoutAnalysis.TextExtractor;

namespace Nexovant.InsuranceCRM.Web;

internal static class PolicyPdfPreview
{
    private const string Path = "/policy-pdf-preview";
    private const long MaxBytes = 2 * 1024 * 1024;
    private static readonly TimeSpan MatchTimeout = TimeSpan.FromSeconds(1);

    public static void Map(WebApplication app)
    {
        app.MapGet(Path, (HttpContext context, IAntiforgery antiforgery) =>
            Render(context, antiforgery));
        app.MapPost(Path, (HttpContext context, IAntiforgery antiforgery, IFormFile pdf) =>
            Read(context, antiforgery, pdf))
            .WithMetadata(new Microsoft.AspNetCore.Mvc.RequestSizeLimitAttribute(MaxBytes + 16 * 1024));
    }

    private static IResult Read(HttpContext context, IAntiforgery antiforgery, IFormFile pdf)
    {
        if (pdf.Length is <= 0 or > MaxBytes)
        {
            return Render(context, antiforgery, "Choose a PDF up to 2 MB.");
        }

        try
        {
            using var stream = pdf.OpenReadStream();
            using var document = PdfDocument.Open(stream);
            if (document.NumberOfPages != 2)
            {
                return Render(context, antiforgery, "This test supports the two-page United India motor policy schedule.");
            }

            var schedule = Normalize(ContentOrderTextExtractor.GetText(document.GetPage(1)));
            var premium = Normalize(ContentOrderTextExtractor.GetText(document.GetPage(2)));
            if (!schedule.Contains("PRIVATE CAR STANDALONE OWN DAMAGE", StringComparison.OrdinalIgnoreCase)
                || !premium.Contains("United India Insurance Company Limited", StringComparison.OrdinalIgnoreCase))
            {
                return Render(context, antiforgery, "This PDF does not match the United India standalone Own Damage format used for this test. A scanned PDF needs OCR.");
            }

            var registration = Extract(schedule, @"Registration\s*Number\s*:?\s*([A-Z]{2}\s*-?\s*\d{2}\s*-?\s*[A-Z]{1,3}\s*-?\s*\d{4})");
            var fields = new (string Label, string Value)[]
            {
                ("Insurer", "United India Insurance Company Limited"),
                ("Coverage", "Standalone Own Damage"),
                ("Policy number", Extract(schedule, @"Policy\s*Number\s*:\s*([A-Z0-9]+)")),
                ("Insured name (as printed)", Extract(schedule, @"Insured\s*Name\s*/\s*ID\s*:\s*([^/]+?)\s*/\s*\d+")),
                ("Insured mobile", Extract(schedule, @"Telephone\s*:\s*Mobile\s*:\s*(\+?\d{10,13})(?!\d)")),
                ("Vehicle registration", registration.Replace(" ", "", StringComparison.Ordinal).Replace("-", "", StringComparison.Ordinal)),
                ("Vehicle make and model", Extract(schedule, @"Vehicle\s*Make\s*&\s*Model\s*:?\s*(.+?)\s+Type\s*Of\s*Body")),
                ("Manufacture year", Extract(schedule, @"Year\s*Of\s*Manufacture\s*:?\s*(?:Vehicle\s*Weight\s*\(Kg\.\)\s*)?((?:19|20)\d{2})\b")),
                ("Registration date", Extract(schedule, @"Registration\s*Date\s*:?\s*(\d{2}/\d{2}/\d{4})")),
                ("Fuel type", Extract(schedule, @"Type\s*Of\s*Body\s*/\s*Fuel\s*Type\s*:?\s*[A-Z ]+\s*/\s*([A-Z]+)")),
                ("Chassis number", Extract(schedule, @"Chassis\s*Number\s*:?\s*([A-HJ-NPR-Z0-9]{17})\b")),
                ("Engine number", Extract(schedule, @"Obsolete\s*Vehicle\s*&\s*Engine\s*Number\s*:?\s*(?:Yes|No)\s*&\s*([A-Z0-9]+)\b")),
                ("Own Damage start", Extract(schedule, @"Insurance\s*Start\s*Date\s*&\s*Time\s*:\s*(\d{2}/\d{2}/\d{4})")),
                ("Own Damage expiry", Extract(schedule, @"Insurance\s*expiry\s*Date\s*&\s*Time\s*:\s*(\d{2}/\d{2}/\d{4})")),
                ("Insured Declared Value (₹)", Extract(schedule, @"LPG\s*Kit\s+Total\s+(?:Co-\s*Insurance\s*Details\s+)?[\d,]+\s+(?:[\d,]+\s+){5}([\d,]+)\b")),
                ("Gross Own Damage premium (₹)", Extract(premium, @"Gross\s*OD\s*([\d,]+\.\d{2})")),
                ("Total payable premium (₹)", Extract(premium, @"TOTAL\s*PAYABLE\s*PREMIUM\s*([\d,]+\.\d{2})")),
                ("Existing Third Party policy number", Extract(premium, @"Existing\s*TP\s*Policy\s*Details\s*:.*?\b(\d{10,}[A-Z]\d{6,})\b")),
                ("Existing Third Party expiry", Extract(premium, @"Existing\s*TP\s*Policy\s*Details\s*:.*?\d{2}/\d{2}/\d{4}\s+(\d{2}/\d{2}/\d{4})")),
            };

            return Render(context, antiforgery, fields: fields);
        }
        catch (Exception exception) when (exception is not OutOfMemoryException and not OperationCanceledException)
        {
            return Render(context, antiforgery, "The PDF could not be read. Choose an unlocked, text-based policy PDF.");
        }
    }

    private static string Normalize(string text) => Regex.Replace(text, @"\s+", " ", RegexOptions.None, MatchTimeout);

    private static string Extract(string text, string pattern) =>
        Regex.Match(text, pattern, RegexOptions.IgnoreCase | RegexOptions.CultureInvariant, MatchTimeout).Groups[1].Value;

    private static IResult Render(HttpContext context, IAntiforgery antiforgery, string? message = null,
        (string Label, string Value)[]? fields = null)
    {
        context.Response.Headers.CacheControl = "no-store";
        var tokens = antiforgery.GetAndStoreTokens(context);
        var encoder = HtmlEncoder.Default;
        var rows = fields is null ? "" : string.Concat(fields.Select(field =>
            $"<tr><th scope=\"row\">{encoder.Encode(field.Label)}</th><td>{encoder.Encode(string.IsNullOrEmpty(field.Value) ? "Needs review" : field.Value)}</td></tr>"));
        var result = fields is null ? "" : $"<h2>Extracted fields</h2><table>{rows}</table>";
        var status = message is null ? "" : $"<p role=\"alert\">{encoder.Encode(message)}</p>";
        return Results.Content($$"""
            <!doctype html>
            <html lang="en">
            <head>
              <meta charset="utf-8">
              <meta name="viewport" content="width=device-width, initial-scale=1">
              <title>Policy PDF preview · Nexovant Insurance CRM</title>
              <style>
                body { font: 1rem system-ui; color: #182638; background: #f4f7fb; margin: 0; }
                main { max-width: 42rem; margin: 2rem auto; padding: 1.5rem; background: white; border-radius: 1rem; }
                form { display: grid; gap: .75rem; justify-items: start; }
                button { background: #164884; color: white; border: 0; border-radius: .4rem; padding: .65rem 1rem; font: inherit; }
                table { width: 100%; border-collapse: collapse; }
                th, td { text-align: left; border-bottom: 1px solid #dce5ef; padding: .6rem; overflow-wrap: anywhere; }
              </style>
            </head>
            <body>
              <main>
                <h1>Policy PDF preview</h1>
                <p>Test a United India standalone Own Damage schedule. Review the extracted values against the PDF. This preview does not save a policy.</p>
                <form action="{{Path}}" method="post" enctype="multipart/form-data">
                  <input type="hidden" name="{{encoder.Encode(tokens.FormFieldName)}}" value="{{encoder.Encode(tokens.RequestToken ?? "")}}">
                  <label for="pdf">Policy PDF (up to 2 MB)</label>
                  <input id="pdf" name="pdf" type="file" accept="application/pdf,.pdf" required>
                  <button type="submit">Extract policy details</button>
                </form>
                {{status}}
                {{result}}
              </main>
            </body>
            </html>
            """, "text/html; charset=utf-8");
    }
}
#endif
