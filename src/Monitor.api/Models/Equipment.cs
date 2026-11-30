namespace Monitor.api.Models;

public class Equipment{
    public int Id {get; set;}
    public string Name{get; set;} = "";
    public string Location{get; set;} = "";
    public List<Sensor> Sensors { get; set; } = new();
}
