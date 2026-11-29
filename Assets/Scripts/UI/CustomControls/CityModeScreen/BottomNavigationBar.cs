using System.Linq;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class BottomNavigationBar : VisualElement
{
    public readonly Button crewButton = new Button { text = "Crew" }
        .TextColor(UiUtils.HexToRgb("#74def4"))
        .BackgroundImage(UiUtils.LoadTexture("bottom_bar_button"))
        .Width(60);
    public readonly Button trainButton = new Button { text = "Train" }
        .TextColor(UiUtils.HexToRgb("#74def4"))
        .BackgroundImage(UiUtils.LoadTexture("bottom_bar_button"))
        .Width(60);
    public readonly Button deployButton = new Button { text = "Deploy" }
        .TextColor(UiUtils.HexToRgb("#74def4"))
        .BackgroundImage(UiUtils.LoadTexture("bottom_bar_button"))
        .Width(60);

    private readonly Label _deployedMissionListCountLabel = new Label().Margin(0).Padding(0);

    public BottomNavigationBar()
    {
        this.FlexRow().JustifyContent(Justify.SpaceBetween);

        VisualElement buttonGroup = new VisualElement().FlexRow();

        crewButton.clicked += ShowCrewList;

        trainButton.clicked += () =>
            UiManager.Instance.CityModeScreen.trainList.Show(CityModeManager.Instance.Trains);

        deployButton.visible = false;

        buttonGroup.Add(crewButton);
        buttonGroup.Add(trainButton);
        buttonGroup.Add(deployButton);
        Add(buttonGroup);

        VisualElement deployedMissionListButtonContainer = new VisualElement().Position(
            Position.Relative
        );
        Add(deployedMissionListButtonContainer);

        Button deployedMissionListButton = new Button()
            .BackgroundImage(UiUtils.LoadTexture("bottom_bar_deployed_mission_button"))
            .Width(400);
        deployedMissionListButton.clicked += () =>
        {
            VisualElement element =
                CityModeManager.Instance.deployedMissions.Count > 0
                    ? UiManager.Instance.CityModeScreen.deployedMissionList
                    : UiManager.Instance.CityModeScreen.map;
            UiManager.Instance.CityModeScreen.ChangeRightPanel(element);
        };
        deployedMissionListButtonContainer.Add(deployedMissionListButton);

        VisualElement deployedMissionListLabelContainer = new VisualElement()
            .Position(Position.Absolute)
            .Display(DisplayStyle.None)
            .BackgroundColor(Color.red)
            .TextColor(Color.white)
            .Top(0)
            .Left(0)
            .Translate(UiUtils.GetLengthPercentage(-50), UiUtils.GetLengthPercentage(-50))
            .BorderRadius(UiUtils.GetLengthPercentage(50))
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .Width(16)
            .Height(16);
        deployedMissionListLabelContainer.Add(_deployedMissionListCountLabel);
        deployedMissionListButtonContainer.Add(deployedMissionListLabelContainer);

        this.Query<Button>()
            .ForEach(button =>
            {
                button.ToggleBorder(false).BackgroundColor(Color.clear);
            });
    }

    public void ShowCrewList()
    {
        Crew[] selectedCrews = { };

        Button restButton = new() { text = "REST" };
        restButton.clicked += () =>
        {
            VisualElement container = new VisualElement()
                .FlexRow()
                .Width(UiUtils.GetLengthPercentage(100))
                .JustifyContent(Justify.FlexEnd);

            Button applyRestButton = new Button { text = "REST" }.Display(DisplayStyle.None);
            applyRestButton.clicked += () =>
            {
                Crew[] selectedCrews = CityModeManager
                    .Instance.crews.Where(c => c.Selected)
                    .ToArray();

                foreach (Crew crew in selectedCrews)
                    crew.isResting = true;

                ShowCrewList();
            };
            container.Add(applyRestButton);

            UiManager.Instance.CityModeScreen.crewSelectionPanel.Show(
                CityModeManager
                    .Instance.crews.Where(c =>
                        !c.isResting
                        && c.deployedMission is null
                        && c.Status != PassengerStatus.Comfortable
                    )
                    .ToArray(),
                (crews) =>
                {
                    int selectedCount = crews.Where(c => c.Selected).Count();

                    if (selectedCount > 0)
                    {
                        applyRestButton.Display(DisplayStyle.Flex);
                        applyRestButton.text = $"REST\n{selectedCount}";
                    }
                    else
                    {
                        applyRestButton.Display(DisplayStyle.None);
                        applyRestButton.text = "REST";
                    }
                },
                GetBracketText,
                ShowCrewList,
                container
            );
        };

        Button cureButton = new() { text = "CURE" };
        cureButton.clicked += () =>
        {
            VisualElement container = new VisualElement()
                .FlexRow()
                .Width(UiUtils.GetLengthPercentage(100))
                .JustifyContent(Justify.FlexEnd);

            Button applyCureButton = new Button { text = "CURE" }.Display(DisplayStyle.None);
            applyCureButton.clicked += () =>
            {
                Crew[] selectedCrews = CityModeManager
                    .Instance.crews.Where(c => c.Selected)
                    .ToArray();

                if (
                    selectedCrews.Length
                    > CityModeManager.Instance.GetMaterialValue(MaterialType.Supplies)
                )
                {
                    UiUtils.ShowError("Not enough supplies");
                    return;
                }

                CityModeManager.Instance.IncrementMaterialValue(
                    MaterialType.Supplies,
                    -selectedCrews.Count()
                );

                foreach (Crew crew in selectedCrews)
                    crew.MakeBetter();

                ShowCrewList();
            };
            container.Add(applyCureButton);

            UiManager.Instance.CityModeScreen.crewSelectionPanel.Show(
                CityModeManager
                    .Instance.crews.Where(c =>
                        !c.isResting
                        && c.deployedMission is null
                        && c.Status != PassengerStatus.Comfortable
                    )
                    .ToArray(),
                (crews) =>
                {
                    int selectedCount = crews.Where(c => c.Selected).Count();

                    if (selectedCount > 0)
                    {
                        applyCureButton.Display(DisplayStyle.Flex);
                        applyCureButton.text = $"CURE\n{selectedCount}";
                    }
                    else
                    {
                        applyCureButton.Display(DisplayStyle.None);
                        applyCureButton.text = "CURE";
                    }
                },
                GetBracketText,
                ShowCrewList,
                container
            );
        };

        Button newCrewButton = new Button { text = "CREW\n$300" }.MarginLeft(StyleKeyword.Auto);
        newCrewButton.clicked += () =>
        {
            if (CityModeManager.Instance.GetMaterialValue(MaterialType.Payments) < 300)
            {
                UiUtils.ShowError("Not enough payments");
                return;
            }

            if (CityModeManager.Instance.crews.Count >= CityModeManager.MAX_CREW_COUNT)
            {
                UiUtils.ShowError("You may only have up to 200 crews at a time.");
                return;
            }

            CityModeManager.Instance.IncrementMaterialValue(MaterialType.Payments, -300);
            CityModeManager.Instance.crews.Add(new());

            ShowCrewList();
        };

        VisualElement buttonContainer = new VisualElement()
            .Width(UiUtils.GetLengthPercentage(100))
            .FlexRow();

        buttonContainer.Add(restButton);
        buttonContainer.Add(cureButton);

        if (CityModeManager.Instance.crews.Count < CityModeManager.MAX_CREW_COUNT)
            buttonContainer.Add(newCrewButton);

        UiManager.Instance.CityModeScreen.crewSelectionPanel.Show(
            CityModeManager.Instance.crews.ToArray(),
            (crews) =>
                UiManager.Instance.CityModeScreen.ChangeRightPanel(
                    new CrewUpgradePanel(crews.First(c => c.Selected))
                ),
            GetBracketText,
            null,
            buttonContainer
        );
    }

    public void RefreshEventPendingMissionCount()
    {
        int count = CityModeManager.Instance.deployedMissions.Where(e => e.EventPending).Count();

        _deployedMissionListCountLabel.parent.Display(
            count > 0 ? DisplayStyle.Flex : DisplayStyle.None
        );
        _deployedMissionListCountLabel.text = count.ToString();
    }

    private string GetBracketText(Crew crew)
    {
        if (crew.isResting)
            return "Resting";
        if (crew.deployedMission is not null)
            return "Deployed";
        return "";
    }
}
