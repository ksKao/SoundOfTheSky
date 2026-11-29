using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class RescueMissionResolvePanel : VisualElement
{
    private static readonly Texture2D _buttonBackground = UiUtils.LoadTexture(
        "crew_selection_button"
    );
    private static readonly Texture2D _panelBackground = UiUtils.LoadTexture(
        "resolve_passenger_container_panel_background"
    );

    private readonly RescueMission _mission;
    private readonly Button _supplyButton = new();
    private readonly VisualElement _passengerListContainer = new VisualElement()
        .FlexRow()
        .FlexWrap(Wrap.Wrap)
        .Width(UiUtils.GetLengthPercentage(100));
    private readonly VisualElement _crewListContainer = new VisualElement()
        .FlexRow()
        .FlexWrap(Wrap.Wrap)
        .Width(UiUtils.GetLengthPercentage(100));
    private readonly VisualElement _divider = new VisualElement()
        .Height(2)
        .Width(UiUtils.GetLengthPercentage(98))
        .MarginLeft(UiUtils.GetLengthPercentage(1))
        .MarginRight(UiUtils.GetLengthPercentage(1))
        .BackgroundColor(Color.black)
        .MarginTop(16)
        .MarginBottom(16);

    public readonly Button finishButton = new();
    public readonly Button ignoreButton = new();

    public RescueMissionResolvePanel()
    {
        Debug.LogWarning(
            $"Detected calling default constructor of {nameof(RescueMissionResolvePanel)}"
        );
    }

    public RescueMissionResolvePanel(RescueMission mission)
    {
        _mission = mission;

        this.FlexColumn()
            .Height(UiUtils.GetLengthPercentage(100))
            .Width(UiUtils.GetLengthPercentage(100));

        VisualElement container = new VisualElement()
            .BackgroundImage(_panelBackground)
            .PaddingTop(UiUtils.GetLengthPercentage(5))
            .PaddingBottom(UiUtils.GetLengthPercentage(9))
            .PaddingLeft(UiUtils.GetLengthPercentage(3))
            .PaddingRight(UiUtils.GetLengthPercentage(3))
            .FlexColumn()
            .AlignItems(Align.Center)
            .FlexGrow(1);
        // passenger list
        Add(container);

        ScrollView scrollView = new ScrollView { mode = ScrollViewMode.Vertical }
            .FlexColumn()
            .Width(UiUtils.GetLengthPercentage(100));
        scrollView.Add(_passengerListContainer);
        scrollView.Add(_divider);
        scrollView.Add(_crewListContainer);

        container.Add(scrollView);
        Add(container);

        // bottom buttons
        VisualElement bottomButtonsContainer = new VisualElement()
            .FlexRow()
            .MinHeight(90)
            .Width(UiUtils.GetLengthPercentage(100));

        _supplyButton.clicked += () =>
            _mission.UseSupply(_mission.CrewsAndPassengers.Where(p => p.Selected).ToArray());

        ignoreButton.text = "IGNORE";
        ignoreButton.clicked += () => _mission.Ignore();

        finishButton.text = "FINISH";
        finishButton.MarginLeft(StyleKeyword.Auto);
        finishButton.clicked += () => _mission.Finish();

        bottomButtonsContainer.Add(_supplyButton);
        bottomButtonsContainer.Add(ignoreButton);
        bottomButtonsContainer.Add(finishButton);
        Add(bottomButtonsContainer);

        List<Button> buttons = bottomButtonsContainer.Query<Button>().ToList();
        foreach (Button button in buttons)
        {
            button
                .BackgroundImage(_buttonBackground)
                .TextColor(Color.white)
                .Width(100)
                .Height(90)
                .FontSize(24)
                .BackgroundColor(Color.clear)
                .TextAlign(TextAnchor.MiddleCenter)
                .ToggleBorder(false);
        }

        RegisterCallback<AttachToPanelEvent>(OnAttach);
        RegisterCallback<DetachFromPanelEvent>(OnDetach);
    }

    public void RefreshButtonText()
    {
        _supplyButton.text = $"SUPPLY\n{_mission.NumberOfSupplies}";
    }

    private void OnAttach(AttachToPanelEvent e)
    {
        UiManager.Instance.CityModeScreen.deployedMissionList.Remove(_mission.DeployedMissionUi);
        Add(_mission.DeployedMissionUi);
        _mission.DeployedMissionUi.SendToBack();
        _mission.DeployedMissionUi.resolveButton.visible = false;

        _divider.Display(
            _mission.Passengers.Count == 0 || _mission.Crews.Length == 0
                ? DisplayStyle.None
                : DisplayStyle.Flex
        );

        _passengerListContainer.Clear();
        foreach (Passenger passenger in _mission.Passengers)
        {
            passenger.Selected = false;
            _passengerListContainer.Add(passenger.ui);
        }

        _crewListContainer.Clear();
        foreach (Crew crew in _mission.Crews)
        {
            crew.Selected = false;
            _crewListContainer.Add(crew.ui);

            if (_mission.CrewsOnCooldown.Contains(crew))
            {
                crew.bracketLabel.text = "(Cooldown)";
                crew.bracketLabel.Display(DisplayStyle.Flex);
            }
            else
            {
                crew.bracketLabel.text = "";
                crew.bracketLabel.Display(DisplayStyle.None);
            }
        }

        Crew.OnSelect += _mission.UseCrew;
        RefreshButtonText();
    }

    private void OnDetach(DetachFromPanelEvent e)
    {
        _mission.DeployedMissionUi.resolveButton.visible = _mission.EventPending;
        Remove(_mission.DeployedMissionUi);
        UiManager.Instance.CityModeScreen.deployedMissionList.Refresh();

        foreach (Crew crew in _mission.Crews)
        {
            crew.bracketLabel.text = "";
            crew.bracketLabel.Display(DisplayStyle.None);
        }

        Crew.OnSelect -= _mission.UseCrew;
    }
}
