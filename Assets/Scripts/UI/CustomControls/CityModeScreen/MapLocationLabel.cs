using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class MapLocationLabel : VisualElement
{
    private readonly Sprite _citizensIcon = UiUtils.LoadSprite("citizens");

    public MapLocationLabel() =>
        Debug.LogWarning($"Detected calling the default constructor of {nameof(MapLocationLabel)}");

    public MapLocationLabel(Location location)
    {
        this.Display(DisplayStyle.Flex)
            .FlexDirection(
                location.locationSO.mapPinReverse ? FlexDirection.RowReverse : FlexDirection.Row
            )
            .Position(Position.Absolute)
            .Translate(UiUtils.GetLengthPercentage(-50), UiUtils.GetLengthPercentage(-50))
            .Top(UiUtils.GetLengthPercentage(location.locationSO.yMapPinOffsetPercentage))
            .Left(UiUtils.GetLengthPercentage(location.locationSO.xMapPinOffsetPercentage));

        VisualElement nameLabelContainer = new VisualElement()
            .BackgroundColor(UiUtils.HexToRgb("#0172bd"))
            .TextColor(Color.white)
            .FlexRow()
            .AlignItems(Align.Center)
            .JustifyContent(Justify.Center)
            .Width(96)
            .Height(32)
            .MarginRight(8)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);

        Label nameLabel = new(location.locationSO.name.ToUpper());
        nameLabelContainer.Add(nameLabel);

        Image citizensIcon = new Image { sprite = _citizensIcon }.Width(32).Height(32);

        Label numberOfCitizensLabel = new Label { text = location.Citizens.ToString() }
            .TextColor(UiUtils.HexToRgb("#1b1464"))
            .FontSize(24)
            .PaddingRight(0)
            .MarginRight(0);

        Add(nameLabelContainer);
        Add(citizensIcon);
        Add(numberOfCitizensLabel);
        Add(
            new Label("/")
                .FontSize(24)
                .PaddingLeft(0)
                .MarginLeft(0)
                .PaddingRight(0)
                .MarginRight(0)
        );
        Add(
            new Label($"{location.Residents}x")
                .TextColor(UiUtils.HexToRgb("#93278f"))
                .FontSize(24)
                .PaddingLeft(0)
                .MarginLeft(0)
                .PaddingRight(0)
                .MarginRight(0)
        );
    }
}
