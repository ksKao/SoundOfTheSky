using System.Linq;
using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class CityModeScreen : VisualElement, PauseMenuScreen
{
    public readonly MaterialsBar materialBar = new();
    public readonly MissionTypeTab missionTypeTab = new();
    public readonly BottomNavigationBar bottomNavigationBar = new();
    public readonly VisualElement pendingMissionList = new();
    public readonly DeployedMissionList deployedMissionList = new();
    public readonly CrewSelectionPanel crewSelectionPanel = new();
    public readonly TrainList trainList = new();
    public readonly Map map = new();
    public readonly PauseMenu pauseMenu;
    public readonly TutorialOverlay tutorialOverlay = new();

    private readonly VisualElement _right = new();

    public VisualElement RightPanel => _right.Children().FirstOrDefault();

    public CityModeScreen()
    {
        this.Position(Position.Relative)
            .FlexRow()
            .MinHeight(UiUtils.GetLengthPercentage(100))
            .BackgroundImage(UiUtils.LoadTexture("wallpaper"))
            .AlignItems(Align.Center)
            .JustifyContent(Justify.Center)
            .Font("myriad_pro");

        pauseMenu = new(this);

        VisualElement container = new VisualElement()
            .BackgroundImage(UiUtils.LoadTexture("wallpaper_border"))
            .Width(UiUtils.GetLengthPercentage(95))
            .Height(UiUtils.GetLengthPercentage(95))
            .Padding(30, 35)
            .FlexRow();

        VisualElement left = new VisualElement()
            .Width(UiUtils.GetLengthPercentage(50))
            .Height(UiUtils.GetLengthPercentage(100))
            .FlexColumn();
        pendingMissionList.Height(UiUtils.GetLengthPercentage(100));

        left.Add(materialBar);
        left.Add(missionTypeTab);
        left.Add(pendingMissionList);
        left.Add(bottomNavigationBar);

        _right.Width(UiUtils.GetLengthPercentage(50));

        Add(container);

        container.Add(left);
        container.Add(_right);

        ChangeRightPanel(map);
    }

    public void ChangeRightPanel(VisualElement element)
    {
        if (RightPanel == element)
            return;

        _right.Clear();

        if (element is not null)
        {
            _right.Add(element);
            element.Height(UiUtils.GetLengthPercentage(100));
        }
        else
        {
            _right.Add(map);
        }
    }

    public void RefreshMissionList(MissionType selectedType)
    {
        pendingMissionList.Clear();

        int i = 0;
        foreach (Mission mission in CityModeManager.Instance.PendingMissions)
        {
            if (mission.Type != selectedType)
                continue;

            pendingMissionList.Add(mission.PendingMissionUi);
            mission.PendingMissionUi.BackgroundImage(
                Mission.pendingMissionBarBackground[i % Mission.pendingMissionBarBackground.Length]
            );

            i++;
        }

        CityModeManager.Instance.SelectedPendingMission = null;
    }

    public string GetSaveFilePath(int index)
    {
        return CityModeManager.GetSaveFilePath(index);
    }

    public bool OnSave()
    {
        return CityModeManager.Instance.SaveGame();
    }

    public void DisableScreenInput()
    {
        InputManager.Instance.InputAction.CityMode.Disable();
    }

    public void EnableScreenInput()
    {
        InputManager.Instance.InputAction.CityMode.Enable();
    }
}
