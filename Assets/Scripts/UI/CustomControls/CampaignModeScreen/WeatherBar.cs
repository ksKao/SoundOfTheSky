using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class WeatherBar : VisualElement
{
    public const string DEGREE_SYMBOL = "°";

    public readonly Label temperatureLabel = new Label { text = $"0{DEGREE_SYMBOL}" }
        .TextAlign(TextAnchor.MiddleCenter)
        .PaddingLeft(0)
        .PaddingRight(0)
        .MarginLeft(0)
        .MarginRight(0)
        .FontSize(28)
        .Display(DisplayStyle.None);
    public readonly Label timeLabel = new Label { text = $"00:00" }
        .TextAlign(TextAnchor.MiddleCenter)
        .FontSize(18)
        .PaddingLeft(0)
        .PaddingRight(0)
        .MarginLeft(0)
        .MarginRight(0);
    public readonly Label dayLabel = new Label { text = $"DAY 1" }
        .TextAlign(TextAnchor.MiddleCenter)
        .FontSize(18)
        .PaddingLeft(0)
        .PaddingRight(0)
        .MarginLeft(0)
        .MarginRight(0);
    public readonly Label maxDaysLabel = new Label
    {
        text =
            $"{(CampaignModeManager.Instance == null ? CampaignModeManager.MAX_DAYS : CampaignModeManager.Instance.MaxDays)} Days",
    }
        .TextColor(new Color(0, 0.44f, 0.74f))
        .FontStyle(FontStyle.Bold)
        .BackgroundColor(Color.white)
        .BorderRadius(4)
        .FontSize(28)
        .PaddingTop(16)
        .PaddingBottom(16)
        .PaddingLeft(24)
        .PaddingRight(24)
        .MarginLeft(0)
        .MarginRight(0);
    public readonly WeatherBarIcons weatherBarIcons = new();

    public WeatherBar()
    {
        this.BackgroundColor(new Color(0.29f, 0.36f, 0.38f, 0.7f))
            .Width(UiUtils.GetLengthPercentage(80))
            .Height(UiUtils.GetLengthPercentage(60))
            .Position(Position.Absolute)
            .Top(60)
            .Right(30)
            .BorderRadius(12)
            .FlexRow()
            .Padding(16);

        AspectRatio leftContainer = new AspectRatio
        {
            modifyParentStyle = false,
            WidthRatio = 1,
            HeightRatio = 1,
        }
            .BackgroundColor(Color.white)
            .TextColor(new Color(0, 0.44f, 0.74f))
            .FlexColumn()
            .AlignItems(Align.Center)
            .JustifyContent(Justify.SpaceAround)
            .BorderRadius(4)
            .Font("ronix")
            .MarginRight(24);

        leftContainer.Add(temperatureLabel);
        leftContainer.Add(timeLabel);
        leftContainer.Add(dayLabel);

        Add(leftContainer);

        VisualElement centerContainer = new VisualElement()
            .Position(Position.Relative)
            .FlexGrow(1)
            .Overflow(Overflow.Hidden);

        AspectRatio heidiIconContainer = new()
        {
            modifyParentStyle = false,
            WidthRatio = 1,
            HeightRatio = 1,
        };

        heidiIconContainer.Add(
            new Image { sprite = UiUtils.LoadSprite("heidi_icon_square", Scene.CampaignMode) }
                .Width(UiUtils.GetLengthPercentage(100))
                .Height(UiUtils.GetLengthPercentage(100))
        );

        centerContainer.Add(weatherBarIcons);
        centerContainer.Add(heidiIconContainer);
        Add(centerContainer);

        VisualElement rightContainer = new VisualElement()
            .FlexColumn()
            .AlignItems(Align.Center)
            .MaxWidth(UiUtils.GetLengthPercentage(15))
            .JustifyContent(Justify.SpaceEvenly)
            .MarginLeft(24);

        rightContainer.Add(
            new Image() { sprite = UiUtils.LoadSprite("arrivals_badge", Scene.CampaignMode) }
        );

        rightContainer.Add(maxDaysLabel);

        Add(rightContainer);
    }
}
