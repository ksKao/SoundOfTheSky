using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class SubtitleScene : VisualElement
{
    public readonly Label titleLabel = new Label()
        .FontSize(32)
        .FontStyle(FontStyle.Bold)
        .TextColor(Color.white);
    public readonly Label textLabel = new Label()
        .FontSize(24)
        .TextColor(Color.white)
        .Width(UiUtils.GetLengthPercentage(75))
        .WhiteSpace(WhiteSpace.Normal)
        .TextAlign(TextAnchor.MiddleCenter);

    public SubtitleScene()
    {
        this.Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
            .Display(DisplayStyle.Flex)
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .Position(Position.Relative)
            .FlexDirection(FlexDirection.Column)
            .BackgroundColor(new Color(1, 0, 0, 0));

        Add(titleLabel);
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
