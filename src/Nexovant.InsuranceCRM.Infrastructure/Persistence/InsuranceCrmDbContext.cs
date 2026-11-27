using Microsoft.EntityFrameworkCore;

namespace Nexovant.InsuranceCRM.Infrastructure.Persistence;

public sealed class InsuranceCrmDbContext(DbContextOptions<InsuranceCrmDbContext> options)
    : DbContext(options)
{
    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        ArgumentNullException.ThrowIfNull(modelBuilder);

        modelBuilder.ApplyConfigurationsFromAssembly(typeof(InsuranceCrmDbContext).Assembly);
        base.OnModelCreating(modelBuilder);
    }
}
