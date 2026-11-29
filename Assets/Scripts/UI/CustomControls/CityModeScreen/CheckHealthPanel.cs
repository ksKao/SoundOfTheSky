using UnityEngine;
using UnityEngine.UIElements;

public class CheckHealthPanel : VisualElement
{
    private readonly VisualElement _passengersContainer = new VisualElement()
        .BackgroundImage(UiUtils.LoadTexture("crew_selection_panel_background"))
        .Padding(UiUtils.GetLengthPercentage(5), UiUtils.GetLengthPercentage(3))
        .FlexRow()
        .FlexWrap(Wrap.Wrap)
        .FlexGrow(1);
    private readonly Mission _mission;

    public CheckHealthPanel()
    {
        Debug.LogWarning($"Calling default constructor of {nameof(CheckHealthPanel)}.");
    }

    public CheckHealthPanel(Mission mission)
    {
        _mission = mission;

        this.FlexColumn().Height(UiUtils.GetLengthPercentage(100));

        VisualElement buttonContainer = new VisualElement()
            .FlexRow()
            .AlignItems(Align.Center)
            .Width(UiUtils.GetLengthPercentage(100));

        Button backButton = new Button { text = "BACK" }
            .BackgroundImage(UiUtils.LoadTexture("crew_selection_button"))
            .TextColor(Color.white)
            .Width(100)
            .Height(90)
            .FontSize(24)
            .BackgroundColor(Color.clear)
            .ToggleBorder(false);
        backButton.clicked += () =>
            UiManager.Instance.CityModeScreen.ChangeRightPanel(
                UiManager.Instance.CityModeScreen.deployedMissionList
            );

        buttonContainer.Add(backButton);

        Add(_passengersContainer);
        Add(buttonContainer);

        RegisterCallback<AttachToPanelEvent>(OnAttach);
        RegisterCallback<DetachFromPanelEvent>(OnDetach);
    }

    public void Refresh()
    {
        _passengersContainer.Clear();

        foreach (Passenger passenger in _mission.CrewsAndPassengers)
        {
            passenger.Selected = false;
            _passengersContainer.Add(passenger.ui);
        }
    }

    private void OnAttach(AttachToPanelEvent e)
    {
        Refresh();

        foreach (Passenger passenger in _mission.CrewsAndPassengers)
            passenger.selectable = false;
    }

    private void OnDetach(DetachFromPanelEvent e)
    {
        foreach (Passenger passenger in _mission.CrewsAndPassengers)
            passenger.selectable = true;
    }
}
