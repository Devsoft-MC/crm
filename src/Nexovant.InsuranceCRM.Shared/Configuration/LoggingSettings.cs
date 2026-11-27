using System.ComponentModel.DataAnnotations;

namespace Nexovant.InsuranceCRM.Contracts.Configuration;

public sealed class LoggingSettings
{
    public const string SectionName = "LoggingSettings";

    [Required]
    public string ApplicationName { get; init; } = "Nexovant.InsuranceCRM.Api";

    [Required]
    public string EnvironmentPropertyName { get; init; } = "Environment";
}
