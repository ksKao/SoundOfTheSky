using DG.Tweening;
using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class CampaignModeScreen : VisualElement
{
    public readonly WeatherBar weatherBar = new();
    public readonly MainChoicesContainer mainChoicesContainer = new();
    public readonly CampaignModeCrewContainer campaignModeCrewContainer = new();
    public readonly PassengersWindow passengersWindow = new();

    private readonly VisualElement _bottomContainer = new VisualElement()
        .Width(UiUtils.GetLengthPercentage(100))
        .FlexGrow(1)
        .FlexRow();
    private readonly CampaignModeMenuButton _campaignModeMenuButton = new();

    public CampaignModeScreen()
    {
        this.BackgroundImage(UiUtils.LoadTexture("background", Scene.CampaignMode))
            .MinHeight(UiUtils.GetLengthPercentage(100))
            .FlexColumn()
            .Font("myriad_pro");

        VisualElement topContainer = new VisualElement()
            .Position(Position.Relative)
            .Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(30));

        Add(topContainer);
        Add(_bottomContainer);
        Add(_campaignModeMenuButton);

        topContainer.Add(passengersWindow);
        topContainer.Add(weatherBar);

        _bottomContainer.Add(
            new Image { sprite = UiUtils.LoadSprite("heidi_portrait", Scene.CampaignMode) }
                .Height(UiUtils.GetLengthPercentage(95))
                .AlignSelf(Align.FlexEnd)
                .Width(UiUtils.GetLengthPercentage(25))
        );
        _bottomContainer.Add(mainChoicesContainer);
        _bottomContainer.Add(campaignModeCrewContainer);
    }

    public void ShowBottomContainer()
    {
        DOTween
            .To(
                () => _bottomContainer.style.marginTop.value.value,
                x => _bottomContainer.MarginTop(UiUtils.GetLengthPercentage(x)),
                0,
                0.5f
            )
            .SetEase(Ease.InBounce);
    }

    public void HideBottomContainer(bool transition = true)
    {
        if (transition)
        {
            DOTween
                .To(
                    () => _bottomContainer.style.marginTop.value.value,
                    x => _bottomContainer.MarginTop(UiUtils.GetLengthPercentage(x)),
                    100,
                    0.5f
                )
                .SetEase(Ease.OutBounce);
        }
        else
        {
            _bottomContainer.MarginTop(UiUtils.GetLengthPercentage(100));
        }
    }

    public void SetBackground(string image)
    {
        this.BackgroundImage(UiUtils.LoadTexture(image, Scene.CampaignMode));
    }
}
