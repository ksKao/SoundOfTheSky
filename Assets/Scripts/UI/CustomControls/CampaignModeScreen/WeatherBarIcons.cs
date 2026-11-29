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
            .Height(UiUtils.GetLengthPercentage(100))
            .Width(UiUtils.GetLengthPercentage(100))
            .FlexRow()
            .Left(
                UiUtils.GetLengthPercentage(
                    100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER
                )
            );
    }

    public void Transition()
    {
        DOTween
            .To(
                () => 100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER,
                x => this.Left(UiUtils.GetLengthPercentage(x)),
                0f,
                CampaignModeManager.Instance.DayTransitionDuration
            )
            .SetEase(Ease.Linear)
            .OnComplete(() =>
            {
                this.Left(
                    UiUtils.GetLengthPercentage(
                        100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER
                    )
                );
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
                .Width(
                    UiUtils.GetLengthPercentage(
                        100 / (float)CampaignModeManager.NUMBER_OF_FUTURE_WEATHER
                    )
                )
                .Height(UiUtils.GetLengthPercentage(100))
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
                    .Width(UiUtils.GetLengthPercentage(50))
                    .Height(UiUtils.GetLengthPercentage(50))
            );

            Add(container);
        }
    }
}
