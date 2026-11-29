using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class TitleScene : VisualElement
{
    public readonly Label textLabel = new Label()
        .FontSize(32)
        .FontStyle(FontStyle.Bold)
        .TextColor(Color.white)
        .TextAlign(TextAnchor.MiddleCenter);

    public TitleScene()
    {
        this.WidthPercent(100)
            .HeightPercent(100)
            .Display(DisplayStyle.Flex)
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .Position(Position.Relative)
            .BackgroundColor(new Color(0, 0, 0, 0));

        Add(textLabel);

        RegisterCallback<ClickEvent>(
            (_) =>
            {
                UiManager.Instance.StoryModeScreen.ContinueStory();
            }
        );

        Label continueLabel = new Label { text = "Click anywhere to continue" }
            .Bottom(16)
            .LeftPercent(50)
            .TranslatePercent(-50, 0)
            .TextColor(Color.white)
            .Position(Position.Absolute);

        Add(continueLabel);
    }
}
