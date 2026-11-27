namespace Nexovant.InsuranceCRM.Contracts.Responses;

public sealed record ValidationErrorResponse(
    string Title,
    int Status,
    IReadOnlyDictionary<string, string[]> Errors,
    string? TraceId = null);
