using Microsoft.EntityFrameworkCore;
using Monitor.api.Data;
using Monitor.api.Models;

var builder = WebApplication.CreateBuilder(args);
// Add services to the container.
// Learn more about configuring OpenAPI at https://aka.ms/aspnet/openapi
builder.Services.AddOpenApi();
builder.Services.AddDbContext<MonitorDbContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("MonitorDb")));
var app = builder.Build();
// Configure the HTTP request pipeline.
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
}
app.UseHttpsRedirection();

app.MapGet("/health", () => Results.Ok(new { status = "healthy" }));
app.MapGet("/equipment", async (MonitorDbContext db) =>
    await db.Equipment.ToListAsync());
app.MapPost("/equipment", async (Equipment equipment, MonitorDbContext db) =>
{
    db.Equipment.Add(equipment);
    await db.SaveChangesAsync();
    return Results.Created($"/equipment/{equipment.Id}", equipment);
});
app.Run();

public partial class Program { }