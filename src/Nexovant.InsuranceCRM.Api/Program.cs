using Nexovant.InsuranceCRM.Api.Extensions;
using Nexovant.InsuranceCRM.Application;
using Nexovant.InsuranceCRM.Infrastructure;
using Nexovant.InsuranceCRM.Contracts.Configuration;
using Serilog;

var builder = WebApplication.CreateBuilder(args);

builder.Host.UseSerilog((context, services, loggerConfiguration) =>
{
    var loggingSettings = context.Configuration
        .GetSection(LoggingSettings.SectionName)
        .Get<LoggingSettings>() ?? new LoggingSettings();

    loggerConfiguration
        .ReadFrom.Configuration(context.Configuration)
        .ReadFrom.Services(services)
        .Enrich.FromLogContext()
        .Enrich.WithProperty("Application", loggingSettings.ApplicationName)
        .Enrich.WithProperty(
            loggingSettings.EnvironmentPropertyName,
            context.HostingEnvironment.EnvironmentName);
});

builder.Services
    .AddApplication()
    .AddInfrastructure(builder.Configuration)
    .AddApiServices(builder.Configuration);

var app = builder.Build();

app.UseGlobalExceptionHandling();
app.UseSerilogRequestLogging();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI(options =>
        options.SwaggerEndpoint("/swagger/v1/swagger.json", "Nexovant Insurance CRM API v1"));
}

app.UseHttpsRedirection();
app.UseCors(CorsSettings.PolicyName);

app.MapControllers();
app.MapHealthChecks("/health/live", new()
{
    Predicate = registration => registration.Tags.Contains("live"),
});
app.MapHealthChecks("/health/ready", new()
{
    Predicate = registration => registration.Tags.Contains("ready"),
});

await app.RunAsync();

public partial class Program;
