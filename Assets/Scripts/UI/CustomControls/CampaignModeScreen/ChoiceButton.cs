using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class ChoiceButton : VisualElement
{
    public ChoiceButton()
    {
        Debug.LogWarning($"Detected calling default constructor of {nameof(ChoiceButton)}");
    }

    public ChoiceButton(ActionSO actionSO)
    {
        this.MarginBottom(8);

        Button button = new Button()
            .BorderRadius(8)
            .FlexColumn()
            .AlignItems(Align.FlexStart)
            .JustifyContent(Justify.SpaceBetween)
            .PaddingTop(4)
            .PaddingBottom(4)
            .PaddingLeft(8)
            .PaddingRight(8)
            .FontSize(20)
            .ToggleBorder(false)
            .BackgroundColor(MainChoicesContainer.blueColor)
            .TextColor(Color.white);

        if (actionSO.type == ActionType.Warming)
        {
            button.Add(
                new Label(
                    $"{actionSO.name}: <b>+{actionSO.valueIncrease}{WeatherBar.DEGREE_SYMBOL}</b>"
                ).Padding(0)
            );
        }
        else
        {
            button.Add(
                new Label($"{actionSO.name}: <b>+{actionSO.valueIncrease} health</b>").Padding(0)
            );
        }

        button.Add(new Label($"Crew: {actionSO.crewsNeeded}").Padding(0));
        button.Add(
            new Label(
                $"Cooldown: <b>{actionSO.cooldownMin} - {actionSO.cooldownMax} days</b>"
            ).Padding(0)
        );

        button.clicked += () => CampaignModeManager.Instance.ApplyAction(actionSO);

        Add(button);
    }
}
