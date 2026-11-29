using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class MainChoicesContainer : VisualElement
{
    public static readonly Color blueColor = UiUtils.HexToRgb("#3a4964");

    private readonly VisualElement _choicesContainer = new VisualElement()
        .FlexColumn()
        .JustifyContent(Justify.SpaceBetween)
        .Width(UiUtils.GetLengthPercentage(60))
        .FlexGrow(1)
        .PaddingTop(16)
        .PaddingBottom(8);
    private ActionType _actionType = ActionType.Wellness;

    public ActionType SelectedTab
    {
        get => _actionType;
        set
        {
            _actionType = value;
            RefreshTab();
        }
    }

    public readonly Label topText = new Label()
        .TextColor(Color.white)
        .WhiteSpace(WhiteSpace.Normal)
        .Padding(16)
        .Margin(0)
        .MinHeight(UiUtils.GetLengthPercentage(10));

    public MainChoicesContainer()
    {
        this.BackgroundColor(Color.black)
            .Opacity(0.93f)
            .Height(UiUtils.GetLengthPercentage(95))
            .Width(UiUtils.GetLengthPercentage(45))
            .AlignSelf(Align.Center)
            .BorderRadius(8)
            .FlexColumn()
            .AlignItems(Align.Center)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);

        Add(topText);

        VisualElement tabsContainer = new VisualElement()
            .FlexRow()
            .Width(UiUtils.GetLengthPercentage(60))
            .JustifyContent(Justify.Center);

        Button warmingTab = new Button { text = "Warming" }
            .BorderRadius(8)
            .FontSize(20)
            .BackgroundColor(blueColor)
            .TextColor(Color.white)
            .Width(UiUtils.GetLengthPercentage(38))
            .Display(DisplayStyle.None) // temporarily hide the button from UI
            .ToggleBorder(false);

        warmingTab.clicked += () => SelectedTab = ActionType.Warming;

        Button medicalTab = new Button { text = "Medical" }
            .BorderRadius(8)
            .FontSize(20)
            .BackgroundColor(Color.white)
            .TextColor(blueColor)
            .Width(UiUtils.GetLengthPercentage(38))
            .Display(DisplayStyle.None) // temporarily hide the button from UI
            .ToggleBorder(false);

        medicalTab.clicked += () => SelectedTab = ActionType.Wellness;

        Button skipButton = new Button { text = "Skip" }
            .BackgroundColor(Color.clear)
            .BorderRadius(8)
            .FontSize(20)
            .TextColor(Color.white);

        tabsContainer.Add(warmingTab);
        tabsContainer.Add(medicalTab);
        tabsContainer.Add(skipButton);

        skipButton.clicked += () => CampaignModeManager.Instance.ApplyAction(null);

        Add(tabsContainer);

        Add(_choicesContainer);
    }

    public void RefreshTab()
    {
        if (DataManager.Instance == null)
            return;

        _choicesContainer.Clear();

        foreach (ActionSO action in DataManager.Instance.AllActions)
        {
            if (action.type != SelectedTab)
                continue;

            _choicesContainer.Add(new ChoiceButton(action));
        }
    }
}
