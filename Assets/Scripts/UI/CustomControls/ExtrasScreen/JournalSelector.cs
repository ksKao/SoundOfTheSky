using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class JournalSelector : VisualElement
{
    private readonly Image _backgroundImage = new Image
    {
        sprite = UiUtils.LoadSprite("journal_menu", Scene.Extras),
    }
        .PickingMode(PickingMode.Ignore)
        .Position(Position.Absolute)
        .HeightPercent(100)
        .Width(StyleKeyword.Auto)
        .TopPercent(50)
        .LeftPercent(50)
        .TranslatePercent(-50, -50);

    public JournalSelector()
    {
        this.PickingMode(PickingMode.Ignore)
            .Position(Position.Relative)
            .HeightPercent(100)
            .WidthPercent(100);

        Add(_backgroundImage);

        (float top, float left, float height, float width)[] buttonDimensions =
        {
            (6, 25f, 17.5f, 25),
            (33, 57, 13, 14f),
            (43.5f, 33.5f, 9.5f, 14.5f),
            (51, 57, 9.5f, 19),
            (65, 55, 31, 15f),
            (80.5f, 23.5f, 18, 14)
        };

        for (int i = 0; i < buttonDimensions.Length; i++)
        {
            (float top, float left, float height, float width) = buttonDimensions[i];
            Add(CreateButton(top, left, height, width, i));
        }
    }

    private Button CreateButton(float top, float left, float height, float width, int index)
    {
        Button button = new Button()
            .Position(Position.Absolute)
            .TopPercent(top)
            .LeftPercent(left)
            .WidthPercent(width)
            .HeightPercent(height)
            .BackgroundColor(new Color(0, 0, 0, 0))
            .ToggleBorder(false);

        button.clicked += () =>
        {
            UiManager.Instance.ExtrasScreen.SwitchToJournalView(index);
        };

        return button;
    }
}
