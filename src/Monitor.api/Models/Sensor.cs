namespace Monitor.api.Models;

public class Sensor
{
    public int Id { get; set; }
    public string Name { get; set; } = "";
    public string Unit { get; set; } = "";
    public int EquipmentID{ get; set;} 
    public Equipment Equipment { get; set;} = null!;   
}