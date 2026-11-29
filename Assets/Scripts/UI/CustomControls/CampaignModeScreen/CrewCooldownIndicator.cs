using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class CrewCooldownIndicator : VisualElement
{
    public Label NumberLabel { get; } = new Label { text = "0" }
        .FontSize(64)
        .PaddingLeft(0)
        .PaddingRight(0)
        .PaddingBottom(0)
        .PaddingTop(10)
        .Margin(0)
        .Height(64)
        .TextAlign(TextAnchor.MiddleCenter);

    public CrewCooldownIndicator()
    {
        this.Position(Position.Absolute)
            .FlexRow()
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .BackgroundColor(CampaignModeCrewContainer.backgroundColor)
            .Width(80)
            .Height(80)
            .BorderRadius(8)
            .TextColor(Color.white)
            .Top(UiUtils.GetLengthPercentage(50))
            .Right(0)
            .Translate(UiUtils.GetLengthPercentage(50), UiUtils.GetLengthPercentage(-50))
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);

        Add(NumberLabel);
    }
}
