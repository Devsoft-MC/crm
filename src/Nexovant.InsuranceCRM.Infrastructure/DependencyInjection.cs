using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Nexovant.InsuranceCRM.Infrastructure.Persistence;

namespace Nexovant.InsuranceCRM.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddInfrastructure(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        ArgumentNullException.ThrowIfNull(services);
        ArgumentNullException.ThrowIfNull(configuration);

        services.AddPersistence(configuration);

        return services;
    }
}
