using Nexovant.InsuranceCRM.Web.Components;

var builder = WebApplication.CreateBuilder(args);

builder.Services
    .AddRazorComponents()
    .AddInteractiveServerComponents();

var app = builder.Build();

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/error", createScopeForErrors: true);
    app.UseHsts();
}

app.UseHttpsRedirection();
app.UseAntiforgery();
app.MapStaticAssets();
#if POLICY_PDF_PREVIEW
if (app.Environment.IsDevelopment())
{
    Nexovant.InsuranceCRM.Web.PolicyPdfPreview.Map(app);
}
#endif
app.MapRazorComponents<App>()
    .AddInteractiveServerRenderMode();

await app.RunAsync();
