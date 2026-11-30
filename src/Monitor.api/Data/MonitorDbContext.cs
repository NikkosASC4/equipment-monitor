using Microsoft.EntityFrameworkCore;
using Monitor.api.Models;

namespace Monitor.api.Data;

public class MonitorDbContext : DbContext
{
    public MonitorDbContext(DbContextOptions<MonitorDbContext> options)
        : base(options)
    {
    }

    public DbSet<Equipment> Equipment => Set<Equipment>();
    public DbSet<Sensor> Sensors => Set<Sensor>();
}