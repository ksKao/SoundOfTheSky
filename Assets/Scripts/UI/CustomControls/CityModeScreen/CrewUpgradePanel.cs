using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class CrewUpgradePanel : VisualElement
{
    public CrewUpgradePanel()
    {
        Debug.LogWarning($"Detected calling default constructor of {nameof(TrainUpgradePanel)}.");
    }

    public CrewUpgradePanel(Crew crew)
    {
        this.FlexColumn().JustifyContent(Justify.SpaceBetween).FontSize(24);

        VisualElement upgradeInterfaceContainer = new VisualElement()
            .BackgroundImage(UiUtils.LoadTexture("crew_selection_panel_background"))
            // width = UiUtils.GetLengthPercentage(100),
            // flexGrow = 1,
            .FlexColumn()
            .JustifyContent(Justify.SpaceEvenly)
            .AlignItems(Align.FlexStart)
            .MarginTop(20)
            .MarginBottom(10)
            .PaddingTop(120)
            .PaddingBottom(120)
            .PaddingLeft(40)
            .PaddingRight(40);

        upgradeInterfaceContainer.Add(
            new UpgradeInterface(
                "Medic",
                100,
                crew.MedicLevel,
                $"When using crew member to heal a citizen, there is a {UpgradeInterface.PLACEHOLDER}% chance of changing the status up by 2 health status.",
                crew.MedicLevelPercentage.ToString(),
                () =>
                {
                    if (crew.isResting)
                        UiUtils.ShowError("Crew is currently resting.");
                    else if (crew.deployedMission is not null)
                        UiUtils.ShowError("Crew is currently on a mission");
                    else
                        crew.MedicLevel++;
                    return (crew.MedicLevel, crew.MedicLevelPercentage.ToString());
                }
            )
        );

        upgradeInterfaceContainer.Add(new VisualElement().Height(120));

        upgradeInterfaceContainer.Add(
            new UpgradeInterface(
                "Endurance",
                100,
                crew.EnduranceLevel,
                $"During resupply mission, decrease chance of crew member getting sick by {UpgradeInterface.PLACEHOLDER}%.",
                crew.EnduranceLevelPercentage.ToString(),
                () =>
                {
                    if (crew.isResting)
                        UiUtils.ShowError("Crew is currently resting.");
                    else if (crew.deployedMission is not null)
                        UiUtils.ShowError("Crew is currently on a mission");
                    else
                        crew.EnduranceLevel++;
                    return (crew.EnduranceLevel, crew.EnduranceLevelPercentage.ToString());
                },
                Crew.MAX_ENDURANCE_LEVEL
            )
        );

        Button backButton = new Button { text = "BACK" }
            .BackgroundImage(UiUtils.LoadTexture("back_button"))
            .BackgroundColor(Color.clear)
            .AlignSelf(Align.FlexEnd)
            .TextColor(Color.white)
            .Width(120)
            .Height(100)
            .ToggleBorder(false);
        backButton.clicked += UiManager.Instance.CityModeScreen.bottomNavigationBar.ShowCrewList;

        Add(upgradeInterfaceContainer);
        Add(backButton);
    }
}
