using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class Map : VisualElement
{
    private readonly Texture2D _mapImage = UiUtils.LoadTexture("map");

    public Map()
    {
        this.BackgroundImage(_mapImage)
            .Margin(UiUtils.GetLengthPercentage(2))
            .Position(Position.Relative);

        RegisterCallback<AttachToPanelEvent>((e) => Refresh());
    }

    public void Refresh()
    {
        if (CityModeManager.Instance == null)
            return;
        Clear();

        foreach (Location location in CityModeManager.Instance.Locations)
        {
            Add(new MapLocationLabel(location));
        }
    }
}
