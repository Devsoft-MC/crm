namespace Nexovant.InsuranceCRM.Contracts.Responses;

public sealed record ApiResponse<T>(
    bool Succeeded,
    T? Data,
    string? Message = null,
    IReadOnlyCollection<string>? Errors = null);
