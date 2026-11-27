using System.ComponentModel.DataAnnotations;

namespace Nexovant.InsuranceCRM.Contracts.Configuration;

public sealed class CorsSettings
{
    public const string SectionName = "Cors";
    public const string PolicyName = "ConfiguredOrigins";

    [Required]
    [MinLength(1)]
    public string[] AllowedOrigins { get; init; } = [];
}
