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
        this.Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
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
            .Left(UiUtils.GetLengthPercentage(50))
            .Translate(UiUtils.GetLengthPercentage(-50), 0)
            .TextColor(Color.white)
            .Position(Position.Absolute);

        Add(continueLabel);
    }
}
