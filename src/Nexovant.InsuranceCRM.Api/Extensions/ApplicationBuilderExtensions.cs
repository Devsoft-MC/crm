using Nexovant.InsuranceCRM.Api.Middleware;

namespace Nexovant.InsuranceCRM.Api.Extensions;

public static class ApplicationBuilderExtensions
{
    public static IApplicationBuilder UseGlobalExceptionHandling(this IApplicationBuilder app)
    {
        ArgumentNullException.ThrowIfNull(app);

        return app.UseMiddleware<GlobalExceptionHandlingMiddleware>();
    }
}
