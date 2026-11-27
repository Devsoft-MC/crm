using System.ComponentModel.DataAnnotations;

namespace Nexovant.InsuranceCRM.Contracts.Configuration;

public sealed class DatabaseSettings
{
    public const string SectionName = "Database";

    [Required]
    public string ConnectionString { get; init; } = string.Empty;

    [Range(0, 10)]
    public int MaxRetryCount { get; init; } = 3;
}
