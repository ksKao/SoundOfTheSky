using DG.Tweening;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class ComicScene : VisualElement
{
    private string _text = "";
    private string _speaker = "";
    private string _subtext = "";
    private string _voice = "";
    private bool _attached = false;
    private string _panImage = "";
    private float _panDuration = 0;
    private Tweener _currentTextTween = null;
    private Tweener _currentImageTween = null;
    private readonly VisualElement _comicPanelContainer = new VisualElement()
        .Width(UiUtils.GetLengthPercentage(100))
        .Position(Position.Relative)
        .FlexGrow(1);
    private readonly VisualElement _dialogBox = new VisualElement()
        .Height(UiUtils.GetLengthPercentage(33))
        .Width(UiUtils.GetLengthPercentage(100))
        .Padding(16)
        .TextColor(Color.white)
        .BackgroundColor(new Color(0.165f, 0.18f, 0.243f))
        .FontSize(24);
    private readonly Label _nameLabel = new Label()
        .FontStyle(FontStyle.Bold)
        .MarginBottom(8)
        .RichText(true);
    private readonly Label _textLabel = new Label().WhiteSpace(WhiteSpace.Normal);

    public ComicScene()
    {
        this.Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
            .FlexColumn()
            .BackgroundColor(Color.blue);

        Add(_comicPanelContainer);
        Add(_dialogBox);

        _dialogBox.Add(_nameLabel);
        _dialogBox.Add(_textLabel);

        // replay the typing animation && pan image on attach because the transition might be done when switching scenes.
        RegisterCallback<AttachToPanelEvent>(_ =>
        {
            SetText(_text, _speaker, _subtext, _voice);
            PanImage(_panImage, _panDuration);
            _attached = true;
        });

        RegisterCallback<DetachFromPanelEvent>(_ =>
        {
            _attached = false;
            AudioManager.Instance.StopVoice();
        });

        RegisterCallback<ClickEvent>(_ =>
        {
            if (
                _currentTextTween == null
                || !_currentTextTween.IsActive()
                || _currentTextTween.IsComplete()
            )
            {
                UiManager.Instance.StoryModeScreen.ContinueStory();
            }
            else
            {
                _currentTextTween.Complete();
            }
        });
    }

    public void SetText(string text, string speaker, string subtext, string voice)
    {
        AudioManager.Instance.StopVoice();

        _dialogBox.Display(DisplayStyle.Flex);
        _text = text;
        _speaker = speaker;
        _subtext = subtext;
        _voice = voice;

        _currentTextTween?.Complete();
        _textLabel.text = "";

        if (_attached && !string.IsNullOrEmpty(_voice))
        {
            AudioManager.Instance.PlayVoice(_voice);
        }

        if (string.IsNullOrWhiteSpace(speaker))
        {
            _nameLabel.Display(DisplayStyle.None);
            _textLabel.FontStyle(FontStyle.Italic);
        }
        else
        {
            _nameLabel.Display(DisplayStyle.Flex);
            _nameLabel.text = $"<u>{speaker}</u>";

            if (!string.IsNullOrEmpty(subtext))
                _nameLabel.text += $": <i>[{subtext}]</i>";

            _textLabel.FontStyle(FontStyle.Normal);
        }

        _currentTextTween = DOVirtual
            .Int(
                0,
                text.Length,
                text.Length * 0.02f,
                (x) =>
                {
                    _textLabel.text = text.Substring(0, x);
                }
            )
            .SetEase(Ease.Linear);
    }

    public void PanImage(string image, float duration)
    {
        _panImage = image;
        _panDuration = duration;

        if (string.IsNullOrEmpty(image))
        {
            return;
        }

        if (
            _currentImageTween is not null
            && _currentImageTween.active
            && !_currentImageTween.IsComplete()
        )
            _currentImageTween?.Kill();

        Sprite sprite = UiUtils.LoadSprite(image, Scene.StoryMode);
        float containerWidth = _comicPanelContainer.resolvedStyle.width;
        if (!float.IsFinite(containerWidth) || containerWidth <= 0)
            containerWidth = Screen.width;
        float aspectRatio = (float)sprite.texture.height / sprite.texture.width;

        _comicPanelContainer.Clear();

        Image imageEl = new Image { sprite = sprite }
            .ScaleMode(ScaleMode.StretchToFill)
            .Position(Position.Absolute)
            .Left(0)
            .Top(0)
            .Width(UiUtils.GetLengthPercentage(100))
            .Height(containerWidth * aspectRatio)
            .Translate(0, 0);
        _comicPanelContainer.Add(imageEl);

        _currentImageTween = DOVirtual
            .Float(
                0,
                -66,
                duration,
                (x) =>
                {
                    imageEl.Translate(0, UiUtils.GetLengthPercentage(x));
                }
            )
            .SetEase(Ease.Linear);
    }
}
