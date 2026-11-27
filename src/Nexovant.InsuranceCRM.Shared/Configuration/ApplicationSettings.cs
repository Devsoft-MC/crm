using System.ComponentModel.DataAnnotations;

namespace Nexovant.InsuranceCRM.Contracts.Configuration;

public sealed class ApplicationSettings
{
    public const string SectionName = "Application";

    [Required]
    public string Name { get; init; } = "Nexovant Insurance CRM";

    [Required]
    public string Company { get; init; } = "Nexovant Solutions";

    [Required]
    public string Version { get; init; } = "1.0";
}
