using System;
using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class SettingsMenu : VisualElement
{
    public const string PLAYER_PREFS_FULLSCREEN_ENABLED_KEY = "fullscreenEnabled";
    public const string PLAYER_PREFS_AUTO_ENABLED_KEY = "autoEnabled";
    public const string PLAYER_PREFS_VOLUME_KEY = "volume";

    private const long VOLUME_HOLD_INITIAL_DELAY_MS = 400;
    private const long VOLUME_HOLD_REPEAT_INTERVAL_MS = 75;

    private int _volume = PlayerPrefs.GetInt(PLAYER_PREFS_VOLUME_KEY, 100);

    private readonly Button _fullscreenButton = new Button
    {
        text = PlayerPrefs.GetInt(PLAYER_PREFS_FULLSCREEN_ENABLED_KEY, 1) == 0
            ? "Enable Fullscreen"
            : "Enable Windowed",
    }
        .BackgroundColor(Color.clear)
        .PaddingLeft(0)
        .MarginLeft(0)
        .ToggleBorder(false);

    private readonly Button _autoButton = new Button
    {
        text = PlayerPrefs.GetInt(PLAYER_PREFS_AUTO_ENABLED_KEY, 1) == 0
            ? "Enable Auto"
            : "Disable Auto",
    }
        .BackgroundColor(Color.clear)
        .PaddingLeft(0)
        .MarginLeft(0)
        .ToggleBorder(false);

    public SettingsMenu()
    {
        this.FlexColumn()
            .JustifyContent(Justify.SpaceAround)
            .AlignItems(Align.FlexStart)
            .Font("ronix")
            .TextColor(Color.white)
            .BackgroundColor(UiUtils.semiTransparentBlackColor)
            .Width(400)
            .Padding(16)
            .BorderRadius(8);

        _fullscreenButton.clicked += () =>
        {
            int isFullscreen = PlayerPrefs.GetInt(PLAYER_PREFS_FULLSCREEN_ENABLED_KEY, 1);
            if (isFullscreen == 0)
            {
                PlayerPrefs.SetInt(PLAYER_PREFS_FULLSCREEN_ENABLED_KEY, 1);
                Screen.fullScreen = true;
                _fullscreenButton.text = "Enable Windowed";
            }
            else
            {
                PlayerPrefs.SetInt(PLAYER_PREFS_FULLSCREEN_ENABLED_KEY, 0);
                Screen.fullScreen = false;
                _fullscreenButton.text = "Enable Fullscreen";
            }
        };

        _autoButton.clicked += () =>
        {
            int autoEnabled = PlayerPrefs.GetInt(PLAYER_PREFS_AUTO_ENABLED_KEY, 1);
            if (autoEnabled == 0)
            {
                PlayerPrefs.SetInt(PLAYER_PREFS_AUTO_ENABLED_KEY, 1);
                _autoButton.text = "Disable Auto";
            }
            else
            {
                PlayerPrefs.SetInt(PLAYER_PREFS_AUTO_ENABLED_KEY, 0);
                _autoButton.text = "Enable Auto";
            }
        };

        Add(_fullscreenButton);
        Add(_autoButton);

        InitializeVolumeSettings();
    }

    private void InitializeVolumeSettings()
    {
        VisualElement container = new VisualElement().FlexRow().AlignItems(Align.Center);

        Label volumeLabel = new($"{_volume}%");

        Button minus = new Button { text = "-" }.BackgroundColor(Color.clear).ToggleBorder(false);

        void DecreaseVolume()
        {
            _volume = Math.Max(_volume - 1, 0);
            PlayerPrefs.SetInt(PLAYER_PREFS_VOLUME_KEY, _volume);
            AudioListener.volume = _volume / 100f;
            volumeLabel.text = $"{_volume}%";
        }

        RegisterHoldButton(minus, DecreaseVolume);

        Button plus = new Button { text = "+" }.BackgroundColor(Color.clear).ToggleBorder(false);

        void IncreaseVolume()
        {
            _volume = Math.Min(_volume + 1, 100);
            PlayerPrefs.SetInt(PLAYER_PREFS_VOLUME_KEY, _volume);
            AudioListener.volume = _volume / 100f;
            volumeLabel.text = $"{_volume}%";
        }

        RegisterHoldButton(plus, IncreaseVolume);

        container.Add(new Label("Volume"));
        container.Add(minus);
        container.Add(volumeLabel);
        container.Add(plus);

        Add(container);
    }

    private static void RegisterHoldButton(Button button, Action step)
    {
        IVisualElementScheduledItem repeatTask = null;

        void StopRepeating()
        {
            repeatTask?.Pause();
            repeatTask = null;
        }

        button.RegisterCallback<PointerDownEvent>(
            _ =>
            {
                step();
                repeatTask = button.schedule.Execute(step)
                    .StartingIn(VOLUME_HOLD_INITIAL_DELAY_MS)
                    .Every(VOLUME_HOLD_REPEAT_INTERVAL_MS);
            },
            TrickleDown.TrickleDown
        );

        button.RegisterCallback<PointerUpEvent>(_ => StopRepeating(), TrickleDown.TrickleDown);
        button.RegisterCallback<PointerLeaveEvent>(_ => StopRepeating(), TrickleDown.TrickleDown);
        button.RegisterCallback<PointerCaptureOutEvent>(
            _ => StopRepeating(),
            TrickleDown.TrickleDown
        );
    }
}
