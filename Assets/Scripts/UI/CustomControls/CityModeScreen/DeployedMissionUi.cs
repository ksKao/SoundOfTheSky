using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class DeployedMissionUi : VisualElement
{
    private const string DEPLOYED_MISSION_BACKGROUND_IMAGE_PREFIX = "deployed_mission_background_";
    private const string DEPLOYED_MISSION_BACKGROUND_BORDER_IMAGE_PREFIX =
        DEPLOYED_MISSION_BACKGROUND_IMAGE_PREFIX + "border_";
    private const string DEPLOYED_MISSION_CHECK_HEALTH_BUTTON_BACKGROUND_IMAGE_PREFIX =
        "check_health_button_";
    private const string DEPLOYED_MISSION_RESOLVE_BUTTON_BACKGROUND_IMAGE_PREFIX =
        "resolve_button_";
    private const int NUMBER_OF_DEPLOYED_MISSION_BACKGROUND_VARIATIONS = 5;

    private static readonly Sprite _arrivalsBadgeImage = UiUtils.LoadSprite("arrivals_badge");

    private int _styleIndex = 0;
    private readonly VisualElement _arriveOverlay = new();
    private readonly VisualElement _container = new VisualElement()
        .Width(UiUtils.GetLengthPercentage(100))
        .Height(UiUtils.GetLengthPercentage(100))
        .Position(Position.Relative)
        .Display(DisplayStyle.Flex);
    private readonly VisualElement _contentContainer = new VisualElement()
        .Width(UiUtils.GetLengthPercentage(100))
        .Height(UiUtils.GetLengthPercentage(100))
        .Padding(UiUtils.GetLengthPercentage(3f))
        .FlexDirection(FlexDirection.Row);
    private readonly VisualElement _backgroundImage = new VisualElement()
        .Position(Position.Absolute)
        .Width(UiUtils.GetLengthPercentage(95))
        .Height(UiUtils.GetLengthPercentage(65))
        .Top(UiUtils.GetLengthPercentage(50))
        .Left(UiUtils.GetLengthPercentage(50))
        .Translate(UiUtils.GetLengthPercentage(-50), UiUtils.GetLengthPercentage(-52));
    private readonly VisualElement _borderImage = new VisualElement()
        .Position(Position.Absolute)
        .Width(UiUtils.GetLengthPercentage(100))
        .Height(UiUtils.GetLengthPercentage(100))
        .Top(0)
        .Left(0);

    public Image trainImage = new Image()
        .Width(UiUtils.GetLengthPercentage(100))
        .Height(50);
    public readonly Button checkHealthButton = new Button { text = "Check\nHealth" }
        .TextAlign(TextAnchor.MiddleCenter)
        .FontSize(12)
        .TextColor(Color.white)
        .BackgroundColor(Color.clear)
        .ToggleBorder(false);
    public readonly Mission mission;
    public readonly Label milesRemainingLabel = new();
    public readonly Button resolveButton = new();
    public readonly VisualElement materialLabelsContainer = new();
    public readonly Label routeLabel = new();
    public readonly Label weatherLabel = new();

    public int StyleIndex
    {
        get => _styleIndex;
        set
        {
            _styleIndex = value;
            SetImageStyle(value);
        }
    }

    public DeployedMissionUi()
    {
        Debug.LogWarning($"Detected calling default constructor of {nameof(DeployedMissionUi)}.");
    }

    public DeployedMissionUi(Mission mission)
    {
        this.mission = mission;

        this.MinHeight(UiUtils.GetLengthPercentage(100 / 6f))
            .MaxHeight(UiUtils.GetLengthPercentage(100 / 6f))
            .TextColor(UiUtils.darkBlueTextColor);

        Add(_container);

        StyleIndex = Random.GetRandomIntInRangeInclusive(
            1,
            NUMBER_OF_DEPLOYED_MISSION_BACKGROUND_VARIATIONS
        );
        _container.Add(_backgroundImage);
        _container.Add(_borderImage);

        _container.Add(_contentContainer);

        _arriveOverlay
            .Position(Position.Absolute)
            .Top(UiUtils.GetLengthPercentage(-2))
            .Left(UiUtils.GetLengthPercentage(-0.5f))
            .Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
            .Display(DisplayStyle.None)
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center);
        Add(_arriveOverlay);

        Image arriveLabel = new Image { sprite = _arrivalsBadgeImage }.Width(250).Height(50);
        _arriveOverlay.Add(arriveLabel);

        VisualElement leftContainer = new VisualElement()
            .Width(UiUtils.GetLengthPercentage(15))
            .Height(UiUtils.GetLengthPercentage(100))
            .FlexColumn()
            .AlignItems(Align.Center)
            .JustifyContent(Justify.SpaceBetween);

        VisualElement centerContainer = new VisualElement()
            .Width(UiUtils.GetLengthPercentage(70))
            .Height(UiUtils.GetLengthPercentage(100))
            .FlexDirection(FlexDirection.Column)
            .AlignItems(Align.Center)
            .JustifyContent(Justify.SpaceBetween);

        VisualElement rightContainer = new VisualElement()
            .Width(UiUtils.GetLengthPercentage(15))
            .Height(UiUtils.GetLengthPercentage(100))
            .FlexColumn()
            .AlignItems(Align.Center)
            .JustifyContent(Justify.Center);

        _contentContainer.Add(leftContainer);
        _contentContainer.Add(centerContainer);
        _contentContainer.Add(rightContainer);

        milesRemainingLabel.text = mission.MilesRemaining + " miles";
        leftContainer.Add(milesRemainingLabel);

        checkHealthButton.clicked += mission.OnCheckHealthButtonClicked;
        leftContainer.Add(checkHealthButton);

        weatherLabel.text = mission.weatherSO.name;
        leftContainer.Add(weatherLabel);

        materialLabelsContainer
            .FlexRow()
            .JustifyContent(Justify.SpaceEvenly)
            .AlignItems(Align.Center)
            .Width(UiUtils.GetLengthPercentage(100));
        centerContainer.Add(materialLabelsContainer);

        centerContainer.Add(trainImage);

        VisualElement routeLabelContainer = new VisualElement()
            .FlexRow()
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .Width(UiUtils.GetLengthPercentage(100));

        Label missionTypeLabel = new Label(mission.Type.ToString().ToUpper())
            .TextColor(Color.red)
            .FontStyle(FontStyle.Bold)
            .MarginRight(16);
        routeLabelContainer.Add(missionTypeLabel);

        routeLabel.text =
            $"{mission.Type.ToString().ToUpper()} {mission.Route.start.locationSO.name} - {mission.Route.end.locationSO.name}";
        routeLabelContainer.Add(routeLabel);

        centerContainer.Add(routeLabelContainer);

        resolveButton.text = "Resolve";
        resolveButton.visible = mission.EventPending;
        resolveButton.clicked += mission.OnResolveButtonClicked;
        resolveButton
            .TextAlign(TextAnchor.MiddleCenter)
            .TextColor(Color.white)
            .BackgroundColor(Color.clear)
            .ToggleBorder(false);
        rightContainer.Add(resolveButton);
    }

    public void Arrive()
    {
        mission.GenerateMissionCompleteUi();
        _container.Opacity(0.7f);
        _arriveOverlay.Display(DisplayStyle.Flex);
        _arriveOverlay.BringToFront();
        _arriveOverlay.RegisterCallback<ClickEvent>(
            (_) =>
            {
                mission.MissionStatus = MissionStatus.Completed;
                Complete();
            }
        );
    }

    public void Complete()
    {
        _contentContainer.Clear();
        _container.Opacity(1);
        _arriveOverlay.Display(DisplayStyle.None);
        _contentContainer.Add(mission.MissionCompleteUi);
    }

    public void SetImageStyle(int index)
    {
        _backgroundImage.BackgroundImage(
            UiUtils.LoadTexture(DEPLOYED_MISSION_BACKGROUND_IMAGE_PREFIX + index)
        );
        _borderImage.BackgroundImage(
            UiUtils.LoadTexture(DEPLOYED_MISSION_BACKGROUND_BORDER_IMAGE_PREFIX + index)
        );
        checkHealthButton.BackgroundImage(
            UiUtils.LoadTexture(DEPLOYED_MISSION_CHECK_HEALTH_BUTTON_BACKGROUND_IMAGE_PREFIX + index)
        );
        resolveButton.BackgroundImage(
            UiUtils.LoadTexture(DEPLOYED_MISSION_RESOLVE_BUTTON_BACKGROUND_IMAGE_PREFIX + index)
        );
    }
}
