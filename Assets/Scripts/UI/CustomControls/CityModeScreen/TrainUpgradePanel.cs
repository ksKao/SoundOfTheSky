using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class TrainUpgradePanel : VisualElement
{
    public TrainUpgradePanel()
    {
        Debug.LogWarning($"Detected calling default constructor of {nameof(TrainUpgradePanel)}.");
    }

    public TrainUpgradePanel(Train train)
    {
        this.FlexColumn().FontSize(24);

        VisualElement trainOverviewContainer = new VisualElement()
            .BackgroundImage(UiUtils.LoadTexture("train_upgrade_overview_background"))
            .Height(UiUtils.GetLengthPercentage(15))
            .Width(UiUtils.GetLengthPercentage(100))
            .Padding(25)
            .TextColor(UiUtils.darkBlueTextColor)
            .FlexColumn()
            .AlignItems(Align.Center);

        trainOverviewContainer.Add(
            new Label { text = train.trainSO.name.ToUpper() }.AlignSelf(Align.FlexStart)
        );

        trainOverviewContainer.Add(
            new Image { sprite = train.trainSO.sprite }.Width(600).Height(100)
        );

        Add(trainOverviewContainer);

        VisualElement upgradeInterfaceContainer = new VisualElement()
            .BackgroundImage(UiUtils.LoadTexture("train_upgrade_page_panel"))
            .FlexGrow(1)
            .FlexColumn()
            .JustifyContent(Justify.SpaceEvenly)
            .AlignItems(Align.FlexStart)
            .MarginTop(20)
            .MarginBottom(10)
            .PaddingLeft(40)
            .PaddingRight(40);

        Add(upgradeInterfaceContainer);

        upgradeInterfaceContainer.Add(
            new UpgradeInterface(
                "Cart",
                100,
                train.CartLevel,
                $"Adds a cart to your train, will earn {UpgradeInterface.PLACEHOLDER}x more citizens, resources, supplies, and crew members",
                train.CartLevel.ToString(),
                () =>
                {
                    train.CartLevel++;
                    return (train.CartLevel, train.CartLevel.ToString());
                }
            )
        );
        upgradeInterfaceContainer.Add(
            new UpgradeInterface(
                "Speed",
                100,
                train.SpeedLevel,
                $"Each time you skip an interval, there is a {UpgradeInterface.PLACEHOLDER}% chance of you skipping a second interval immediately",
                train.SpeedLevelPercentage.ToString(),
                () =>
                {
                    train.SpeedLevel++;
                    return (train.SpeedLevel, train.SpeedLevelPercentage.ToString());
                }
            )
        );
        upgradeInterfaceContainer.Add(
            new UpgradeInterface(
                "Warmth",
                100,
                train.WarmthLevel,
                $"Decreases all weather effect by {UpgradeInterface.PLACEHOLDER}%",
                train.WarmthLevelPercentage.ToString(),
                () =>
                {
                    train.WarmthLevel++;
                    return (train.WarmthLevel, train.WarmthLevelPercentage.ToString());
                }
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
        backButton.clicked += () =>
            UiManager.Instance.CityModeScreen.trainList.Show(CityModeManager.Instance.Trains);

        Add(backButton);
    }
}
