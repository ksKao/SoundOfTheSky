using System;
using System.Linq;
using DG.Tweening;
using DG.Tweening.Core;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class RhythmGameScene : VisualElement
{
    private readonly Label _textLabel = new Label()
        .TextColor(Color.white)
        .FontSize(28)
        .WhiteSpace(WhiteSpace.Normal)
        .Width(UiUtils.GetLengthPercentage(100))
        .TextAlign(TextAnchor.UpperLeft);
    private readonly VisualElement _rightPanel = new VisualElement()
        .FlexColumn()
        .JustifyContent(Justify.Center)
        .AlignItems(Align.Center)
        .Height(UiUtils.GetLengthPercentage(100))
        .Width(UiUtils.GetLengthPercentage(40))
        .BackgroundColor(new Color(0, 0, 0, 0.5f))
        .TextColor(Color.white);

    public RhythmGameGameplay RhythmGameGameplay { get; } = new();

    public string CurrentSong { get; set; }

    private TweenerCore<float, float, DG.Tweening.Plugins.Options.FloatOptions> _currentTween =
        null;

    public string Text
    {
        set
        {
            if (_currentTween != null && _currentTween.active)
                _currentTween.Complete();

            float visibleChars = 0;
            _currentTween = DOTween
                .To(
                    () => visibleChars,
                    x =>
                    {
                        visibleChars = x;
                        _textLabel.text = value.Substring(0, (int)Math.Round(visibleChars));
                    },
                    value.Length,
                    value.Length * 0.02f
                )
                .SetEase(Ease.Linear);
        }
    }

    public RhythmGameScene()
    {
        this.FlexRow().Width(UiUtils.GetLengthPercentage(100)).Height(UiUtils.GetLengthPercentage(100));

        VisualElement leftPanel = new VisualElement()
            .Height(UiUtils.GetLengthPercentage(100))
            .Width(UiUtils.GetLengthPercentage(60))
            .BackgroundColor(new Color(0, 0, 0, 0.6f))
            .FlexRow()
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .Padding(46);
        leftPanel.Add(_textLabel);

        Button beginButton = new Button()
            .BackgroundColor(new Color(0, 0, 0, 0))
            .Padding(8)
            .TextColor(Color.white)
            .FontSize(24)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);
        beginButton.Add(new Label("Start Rhythm Game"));
        beginButton.clicked += () =>
        {
            _rightPanel.Remove(beginButton);
            _rightPanel.Add(RhythmGameGameplay);
            RhythmGameGameplay.Play(CurrentSong);
        };

        _rightPanel.Add(beginButton);

        Add(leftPanel);
        Add(_rightPanel);

        leftPanel.RegisterCallback<ClickEvent>(
            (_) =>
            {
                // order is important here for short circuiting, because need to check for active before isComplete()
                if (_currentTween == null || !_currentTween.active || _currentTween.IsComplete())
                    return;

                _currentTween.Complete();
            }
        );

        RegisterCallback<AttachToPanelEvent>(
            (_) =>
            {
                Text = _textLabel.text;
                _rightPanel.Clear();
                _rightPanel.Add(beginButton);
            }
        );
    }

    public void OnRhythmGameFinish()
    {
        if (!_rightPanel.Children().Contains(RhythmGameGameplay))
        {
            return;
        }

        _rightPanel.Remove(RhythmGameGameplay);
        _rightPanel.Add(new Label("Completed").FontSize(32));
        _rightPanel.Add(
            new Label(
                    $"Score: {RhythmGameGameplay.NumberOfHitNotes}/{RhythmGameGameplay.NumberOfNotes}"
                )
                .FontSize(32)
                .MarginTop(16)
                .MarginBottom(16)
        );
        Button continueButton = new Button { text = "Continue" }
            .BackgroundColor(new Color(0, 0, 0, 0))
            .Padding(8)
            .TextColor(Color.white)
            .FontSize(24);

        continueButton.clicked += () =>
        {
            UiManager.Instance.StoryModeScreen.ContinueStory();
        };

        _rightPanel.Add(continueButton);
    }
}
