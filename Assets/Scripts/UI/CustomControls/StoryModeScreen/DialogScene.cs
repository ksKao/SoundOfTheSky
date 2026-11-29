using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using DG.Tweening;
using DG.Tweening.Core;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class DialogScene : VisualElement
{
    // portrait height as a fraction of the scene height. portraits always use this size, no matter
    // how many of them share a side.
    private const float PORTRAIT_HEIGHT_RATIO = 0.8f;

    // gap kept between the outermost portrait and the edge of the left/right side.
    private const float PORTRAIT_EDGE_INSET = 24;

    // portraits slide over each other when a side runs out of room, but never by more than this
    // much of the narrowest portrait, so nobody gets completely hidden.
    private const float MAX_PORTRAIT_OVERLAP_RATIO = 0.4f;

    private const float DIALOG_FONT_SIZE = 29f;

    // approximate rendered line height as a multiple of font size, used to size the dialogue box
    // to show a fixed number of lines at once.
    private const float LINE_HEIGHT_MULTIPLIER = 1.3f;
    private const int VISIBLE_LINE_COUNT = 4;
    private const int MAX_LINE_LENGTH = 80;

    private string _text = "";
    private string _speaker = "";
    private string _subtext = "";
    private string _voice = "";
    private bool _attached = false;
    private TweenerCore<float, float, DG.Tweening.Plugins.Options.FloatOptions> _currentTween =
        null;
    private readonly Label _nameLabel = new Label().MarginRight(8).RichText(true);
    private readonly Label _speakerIconLabel = new() { text = "O)))" };

    // whitespace is Pre so the manual 80-character wrapping in WrapText is respected as-is,
    // instead of the box re-wrapping it again based on pixel width.
    private readonly Label _textLabel = new Label()
        .WhiteSpace(WhiteSpace.Pre)
        .TextAlign(TextAnchor.UpperCenter);
    private readonly ScrollView _textScrollView = new ScrollView(ScrollViewMode.Vertical).Height(
        DIALOG_FONT_SIZE * LINE_HEIGHT_MULTIPLIER * VISIBLE_LINE_COUNT
    );
    private readonly VisualElement _nameLabelContainer = new VisualElement()
        .MarginBottom(8)
        .FlexRow()
        .AlignItems(Align.Center);
    private readonly VisualElement _leftPortraitContainer = CreatePortraitContainer();
    private readonly VisualElement _centerPortraitContainer = CreatePortraitContainer();
    private readonly VisualElement _rightPortraitContainer = CreatePortraitContainer();

    public bool IsReadyToContinue =>
        !AudioManager.Instance.IsVoicePlaying
        && (_currentTween == null || !_currentTween.IsActive() || _currentTween.IsComplete());

    public DialogScene()
    {
        this.Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
            .Position(Position.Relative)
            .FlexRow()
            .AlignItems(Align.FlexEnd);

        VisualElement textContainer = new VisualElement()
            .Width(UiUtils.GetLengthPercentage(98))
            .Position(Position.Absolute)
            .Bottom(16)
            .Left(UiUtils.GetLengthPercentage(50))
            .Translate(UiUtils.GetLengthPercentage(-50), 0)
            .BackgroundColor(new Color(0.165f, 0.18f, 0.243f, 0.9f))
            .FontSize(DIALOG_FONT_SIZE)
            .TextColor(Color.white)
            .Padding(16)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);

        // replay the typing animation on attach because the transition might be done when switching scenes.
        RegisterCallback<AttachToPanelEvent>(_ =>
        {
            _attached = true;
            SetText(_text, _speaker, _subtext, _voice);
            AudioManager.Instance.OnVoiceFinish += OnVoiceFinish;
        });

        RegisterCallback<DetachFromPanelEvent>(_ =>
        {
            _attached = false;
            AudioManager.Instance.StopVoice();
            AudioManager.Instance.OnVoiceFinish -= OnVoiceFinish;
        });

        RegisterCallback<ClickEvent>(_ =>
        {
            if (AudioManager.Instance.IsVoicePlaying && !StoryModeManager.SkipVoiceEnabled)
            {
                return;
            }

            if (_currentTween == null || !_currentTween.IsActive() || _currentTween.IsComplete())
            {
                UiManager.Instance.StoryModeScreen.ContinueStory();
            }
            else
            {
                _currentTween.Complete();
            }
        });

        Add(_leftPortraitContainer);
        Add(_centerPortraitContainer);
        Add(_rightPortraitContainer);

        // the portraits are sized from the container, so they have to be laid out again whenever it
        // resizes.
        RegisterPortraitLayout(_leftPortraitContainer, PortraitAnchor.Left);
        RegisterPortraitLayout(_centerPortraitContainer, PortraitAnchor.Center);
        RegisterPortraitLayout(_rightPortraitContainer, PortraitAnchor.Right);

        Add(textContainer);
        textContainer.Add(_nameLabelContainer);
        textContainer.Add(_textScrollView);
        _textScrollView.Add(_textLabel);

        _nameLabelContainer.Add(_nameLabel);
        _nameLabelContainer.Add(_speakerIconLabel);
    }

    public void SetText(string text, string speaker, string subtext, string voice)
    {
        AudioManager.Instance.StopVoice();

        _text = text;
        _speaker = speaker;
        _subtext = subtext;
        _voice = voice;
        _currentTween?.Complete();
        _textLabel.text = "";

        // the portraits usually get set right after this, but the speaker can also change on its own
        // (e.g. when the scene is re-attached), so keep the drawing order in sync here too.
        BringSpeakerToFront(_leftPortraitContainer);
        BringSpeakerToFront(_centerPortraitContainer);
        BringSpeakerToFront(_rightPortraitContainer);

        if (_attached && !string.IsNullOrEmpty(_voice))
        {
            _speakerIconLabel.Display(DisplayStyle.Flex);
            AudioManager.Instance.PlayVoice(_voice);
        }

        if (string.IsNullOrWhiteSpace(speaker))
        {
            _nameLabelContainer.Display(DisplayStyle.None);
            _textLabel.FontStyle(FontStyle.Italic);
        }
        else
        {
            _nameLabelContainer.Display(DisplayStyle.Flex);
            _nameLabel.text = $"<b><u>{speaker}</u></b>";

            if (!string.IsNullOrEmpty(subtext))
                _nameLabel.text += $": <i>[{subtext}]</i>";

            _textLabel.FontStyle(FontStyle.Normal);
        }

        string wrappedText = WrapText(text, MAX_LINE_LENGTH);
        float visibleChars = 0;

        _currentTween = DOTween
            .To(
                () => visibleChars,
                x =>
                {
                    visibleChars = x;
                    _textLabel.text = wrappedText.Substring(0, (int)Math.Round(visibleChars));
                },
                wrappedText.Length,
                wrappedText.Length * 0.02f
            )
            .SetEase(Ease.Linear);

        // just complete the tween for now due to requirement change
        _currentTween.Complete();
    }

    // greedily wraps text so each line is at most maxLineLength characters (including spaces),
    // breaking on word boundaries. existing newlines in the source text are kept as paragraph breaks.
    private static string WrapText(string text, int maxLineLength)
    {
        string[] paragraphs = text.Split('\n');
        List<string> wrappedParagraphs = new();

        foreach (string paragraph in paragraphs)
        {
            List<string> lines = new();
            StringBuilder currentLine = new();

            foreach (string word in paragraph.Split(' '))
            {
                if (currentLine.Length == 0)
                {
                    currentLine.Append(word);
                }
                else if (currentLine.Length + 1 + word.Length <= maxLineLength)
                {
                    currentLine.Append(' ').Append(word);
                }
                else
                {
                    lines.Add(currentLine.ToString());
                    currentLine.Clear();
                    currentLine.Append(word);
                }
            }

            lines.Add(currentLine.ToString());
            wrappedParagraphs.Add(string.Join("\n", lines));
        }

        return string.Join("\n", wrappedParagraphs);
    }

    public void SetPortraits(
        List<string> leftPortraits,
        List<string> centerPortraits,
        List<string> rightPortraits
    )
    {
        DisplayPortraitsInContainer(leftPortraits, _leftPortraitContainer, PortraitAnchor.Left);
        DisplayPortraitsInContainer(
            centerPortraits,
            _centerPortraitContainer,
            PortraitAnchor.Center
        );
        DisplayPortraitsInContainer(rightPortraits, _rightPortraitContainer, PortraitAnchor.Right);
    }

    private static VisualElement CreatePortraitContainer()
    {
        return new VisualElement()
            .Height(UiUtils.GetLengthPercentage(100))
            .Width(UiUtils.GetLengthPercentage(100f / 3))
            .Display(DisplayStyle.Flex)
            .Position(Position.Relative);
    }

    private static void RegisterPortraitLayout(VisualElement container, PortraitAnchor anchor)
    {
        container.RegisterCallback<GeometryChangedEvent>(_ => LayoutPortraits(container, anchor));
    }

    private void DisplayPortraitsInContainer(
        List<string> portraits,
        VisualElement container,
        PortraitAnchor anchor
    )
    {
        container.Clear();

        foreach (string portrait in portraits)
        {
            string portraitName = portrait.Trim();

            if (string.IsNullOrEmpty(portraitName))
                continue;

            Sprite sprite = UiUtils.LoadSprite(portraitName, Scene.StoryMode);

            if (sprite == null)
                continue;

            // absolutely positioned so the portraits keep their own size instead of being squeezed
            // by their neighbours, and so the speaker can be moved in front without shifting anyone.
            // the drawing order changes with the speaker, so remember the slot this portrait
            // occupies from left to right.
            Image imageElement = new Image { sprite = sprite }
                .Name(portraitName)
                .ScaleMode(ScaleMode.ScaleToFit)
                .UserData(container.childCount)
                .Position(Position.Absolute)
                .Bottom(0);
            container.Add(imageElement);
        }

        LayoutPortraits(container, anchor);
        BringSpeakerToFront(container);
    }

    private static void LayoutPortraits(VisualElement container, PortraitAnchor anchor)
    {
        float containerWidth = container.resolvedStyle.width;
        float containerHeight = container.resolvedStyle.height;

        if (
            container.childCount == 0
            || float.IsNaN(containerWidth)
            || float.IsNaN(containerHeight)
            || containerWidth <= 0
            || containerHeight <= 0
        )
        {
            return;
        }

        // the children are ordered by who is drawn on top, so go back to the left-to-right order.
        List<Image> portraits = container
            .Children()
            .Cast<Image>()
            .OrderBy(portrait => (int)portrait.userData)
            .ToList();

        float portraitHeight = containerHeight * PORTRAIT_HEIGHT_RATIO;
        float[] widths = new float[portraits.Count];
        float totalWidth = 0;
        float narrowestWidth = float.MaxValue;

        for (int i = 0; i < portraits.Count; i++)
        {
            Rect spriteRect = portraits[i].sprite.rect;
            widths[i] = portraitHeight * (spriteRect.width / spriteRect.height);
            totalWidth += widths[i];
            narrowestWidth = Mathf.Min(narrowestWidth, widths[i]);
        }

        float inset = anchor == PortraitAnchor.Center ? 0 : PORTRAIT_EDGE_INSET;
        float availableWidth = containerWidth - inset;
        float overlap = 0;

        // the portraits never resize, so the only way to fit an extra one in is to slide them together.
        if (portraits.Count > 1 && totalWidth > availableWidth)
        {
            overlap = Mathf.Min(
                (totalWidth - availableWidth) / (portraits.Count - 1),
                narrowestWidth * MAX_PORTRAIT_OVERLAP_RATIO
            );
        }

        float rowWidth = totalWidth - (overlap * (portraits.Count - 1));
        float x = anchor switch
        {
            PortraitAnchor.Left => inset,
            PortraitAnchor.Right => containerWidth - inset - rowWidth,
            _ => (containerWidth - rowWidth) / 2,
        };

        for (int i = 0; i < portraits.Count; i++)
        {
            portraits[i].Width(widths[i]).Height(portraitHeight).Left(x);
            x += widths[i] - overlap;
        }
    }

    private void BringSpeakerToFront(VisualElement container)
    {
        if (string.IsNullOrWhiteSpace(_speaker))
            return;

        VisualElement speakerPortrait = null;

        foreach (VisualElement portrait in container.Children())
        {
            // portraits are named after the character they belong to, e.g. "sara_half" is Sara's.
            string character = portrait.name.Split('_')[0];

            if (character.Equals(_speaker.Trim(), StringComparison.OrdinalIgnoreCase))
                speakerPortrait = portrait;
        }

        // the last child is drawn on top, so overlapping portraits never cover the one talking.
        speakerPortrait?.BringToFront();
    }

    private void OnVoiceFinish()
    {
        _speakerIconLabel.Display(DisplayStyle.None);
    }

    private enum PortraitAnchor
    {
        Left,
        Center,
        Right,
    }
}
