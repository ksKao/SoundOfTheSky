using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class RhythmGameNote : VisualElement
{
    private static readonly Sprite s_heidiCircleSprite = UiUtils.LoadSprite(
        "heidi_circle",
        Scene.StoryMode
    );
    private bool _hit = false;

    public bool Hit
    {
        get => _hit;
        set
        {
            if (value)
            {
                this.Opacity(0.5f);
            }

            _hit = value;
        }
    }
    public BeatmapNote Note { get; private set; }

    public RhythmGameNote()
    {
        Debug.LogWarning($"Calling default constructor of {nameof(RhythmGameNote)}");
    }

    public RhythmGameNote(BeatmapNote note)
    {
        Note = note;

        this.Position(Position.Absolute)
            .BottomPercent(100)
            .LeftPercent(50)
            .TranslatePercent(-50, 0)
            .FlexColumn();

        Image image = new Image { sprite = s_heidiCircleSprite }.TranslatePercent(0, -50);

        if (note.endSecond != -1)
        {
            VisualElement bar = new VisualElement()
                .WidthPercent(100)
                .FlexGrow(1)
                .BackgroundColor(new Color(1, 1, 1, 0.3f));
            Add(bar);

            float ratio =
                (note.endSecond - note.startSecond) / (note.startSecond - note.showSecond);
            this.HeightPercent(ratio * 90);
        }

        Add(image);
    }
}
