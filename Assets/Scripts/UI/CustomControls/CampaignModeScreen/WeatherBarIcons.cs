using System.Linq;
using DG.Tweening;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class WeatherBarIcons : VisualElement
{
    public WeatherBarIcons()
    {
        this.Position(Position.Absolute)
            .HeightPercent(100)
            .WidthPercent(100)
            .FlexRow()
            .LeftPercent(100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER);
    }

    public void Transition()
    {
        DOTween
            .To(
                () => 100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER,
                x => this.LeftPercent(x),
                0f,
                CampaignModeManager.Instance.DayTransitionDuration
            )
            .SetEase(Ease.Linear)
            .OnComplete(() =>
            {
                this.LeftPercent(100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER);
                RepopulateIcons();
            });
    }

    public void RepopulateIcons()
    {
        Clear();

        foreach (
            (CampaignModeWeatherSO weatherSO, bool hidden) in CampaignModeManager
                .Instance
                .FutureWeathers
        )
        {
            VisualElement container = new VisualElement()
                .WidthPercent(100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER)
                .HeightPercent(100)
                .FlexColumn()
                .JustifyContent(Justify.Center)
                .AlignItems(Align.Center);

            container.Add(
                new Image
                {
                    sprite = hidden
                        ? UiUtils.LoadSprite("unknown", Scene.CampaignMode)
                        : weatherSO.sprite,
                }
                    .WidthPercent(50)
                    .HeightPercent(50)
            );

            Add(container);
        }
    }
}
