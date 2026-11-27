using Asp.Versioning;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.OpenApi.Models;
using Nexovant.InsuranceCRM.Infrastructure.Persistence;
using Nexovant.InsuranceCRM.Contracts.Configuration;
using Nexovant.InsuranceCRM.Contracts.Responses;

namespace Nexovant.InsuranceCRM.Api.Extensions;

public static class ServiceCollectionExtensions
{
    public static IServiceCollection AddApiServices(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        ArgumentNullException.ThrowIfNull(services);
        ArgumentNullException.ThrowIfNull(configuration);

        services.AddValidatedOptions<ApplicationSettings>(configuration, ApplicationSettings.SectionName);
        services.AddValidatedOptions<DatabaseSettings>(configuration, DatabaseSettings.SectionName);
        services.AddValidatedOptions<CorsSettings>(configuration, CorsSettings.SectionName);
        services.AddValidatedOptions<LoggingSettings>(configuration, LoggingSettings.SectionName);

        services.AddProblemDetails(options =>
            options.CustomizeProblemDetails = context =>
                context.ProblemDetails.Extensions["traceId"] = context.HttpContext.TraceIdentifier);

        services
            .AddControllers()
            .ConfigureApiBehaviorOptions(options =>
            {
                options.InvalidModelStateResponseFactory = context =>
                {
                    var errors = context.ModelState
                        .Where(entry => entry.Value?.Errors.Count > 0)
                        .ToDictionary(
                            entry => entry.Key,
                            entry => entry.Value!.Errors
                                .Select(error => error.ErrorMessage)
                                .ToArray());

                    return new BadRequestObjectResult(new ValidationErrorResponse(
                        "One or more validation errors occurred.",
                        StatusCodes.Status400BadRequest,
                        errors,
                        context.HttpContext.TraceIdentifier));
                };
            });

        services
            .AddApiVersioning(options =>
            {
                options.DefaultApiVersion = new ApiVersion(1, 0);
                options.AssumeDefaultVersionWhenUnspecified = true;
                options.ReportApiVersions = true;
            })
            .AddApiExplorer(options =>
            {
                options.GroupNameFormat = "'v'VVV";
                options.SubstituteApiVersionInUrl = true;
            });

        services.AddEndpointsApiExplorer();
        services.AddSwaggerGen(options =>
        {
            options.SwaggerDoc("v1", new OpenApiInfo
            {
                Title = "Nexovant Insurance CRM API",
                Version = "v1",
                Description = "Version 1 API surface for Nexovant Insurance CRM.",
            });
        });

        var corsSettings = configuration
            .GetSection(CorsSettings.SectionName)
            .Get<CorsSettings>()
            ?? throw new InvalidOperationException(
                $"Configuration section '{CorsSettings.SectionName}' is required.");

        services.AddCors(options =>
            options.AddPolicy(CorsSettings.PolicyName, policy =>
                policy
                    .WithOrigins(corsSettings.AllowedOrigins)
                    .AllowAnyHeader()
                    .AllowAnyMethod()));

        services
            .AddHealthChecks()
            .AddCheck("self", () => Microsoft.Extensions.Diagnostics.HealthChecks.HealthCheckResult.Healthy(), ["live"])
            .AddDbContextCheck<InsuranceCrmDbContext>("postgresql", tags: ["ready"]);

        return services;
    }

    private static IServiceCollection AddValidatedOptions<TOptions>(
        this IServiceCollection services,
        IConfiguration configuration,
        string sectionName)
        where TOptions : class
    {
        var section = configuration.GetRequiredSection(sectionName);

        services.Configure<TOptions>(section);
        services
            .AddOptions<TOptions>()
            .ValidateDataAnnotations()
            .ValidateOnStart();

        return services;
    }
}
