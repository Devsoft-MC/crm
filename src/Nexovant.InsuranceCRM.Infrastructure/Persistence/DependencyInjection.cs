using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Nexovant.InsuranceCRM.Contracts.Configuration;

namespace Nexovant.InsuranceCRM.Infrastructure.Persistence;

public static class DependencyInjection
{
    public static IServiceCollection AddPersistence(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        ArgumentNullException.ThrowIfNull(services);
        ArgumentNullException.ThrowIfNull(configuration);

        var databaseSettings = configuration
            .GetSection(DatabaseSettings.SectionName)
            .Get<DatabaseSettings>()
            ?? throw new InvalidOperationException(
                $"Configuration section '{DatabaseSettings.SectionName}' is required.");

        services.AddDbContext<InsuranceCrmDbContext>(options =>
            options.UseNpgsql(
                databaseSettings.ConnectionString,
                npgsql => npgsql.EnableRetryOnFailure(databaseSettings.MaxRetryCount)));

        return services;
    }
}
