using DG.Tweening;
using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

public class UiManager : Singleton<UiManager>
{
    public CityModeScreen CityModeScreen { get; private set; }
    public MainMenuScreen MainMenuScreen { get; private set; }
    public CampaignModeScreen CampaignModeScreen { get; private set; }
    public StoryModeScreen StoryModeScreen { get; private set;  }
    public ExtrasScreen ExtrasScreen { get; private set;  }
    public Modal Modal { get; private set; }

    public VisualElement ModalParent
    {
        get
        {
            if (CityModeScreen != null)
                return CityModeScreen;
            else if (MainMenuScreen != null)
                return MainMenuScreen;
            else if (CampaignModeScreen != null)
                return CampaignModeScreen;
            else if (StoryModeScreen != null)
                return StoryModeScreen;
            else if (ExtrasScreen != null)
                return ExtrasScreen;
            else
                return null;
        }
    }

    protected override void Awake()
    {
        base.Awake();

        Screen.fullScreen =
            PlayerPrefs.GetInt(SettingsMenu.PLAYER_PREFS_FULLSCREEN_ENABLED_KEY, 1) == 1;

        UIDocument uiDocument = FindFirstObjectByType<UIDocument>();

        if (uiDocument == null)
        {
            Debug.LogWarning($"Could not find {nameof(UIDocument)} object in scene.");
        }
        else
        {
            CityModeScreen = uiDocument.rootVisualElement.Q<CityModeScreen>();
            MainMenuScreen = uiDocument.rootVisualElement.Q<MainMenuScreen>();
            CampaignModeScreen = uiDocument.rootVisualElement.Q<CampaignModeScreen>();
            StoryModeScreen = uiDocument.rootVisualElement.Q<StoryModeScreen>();
            ExtrasScreen = uiDocument.rootVisualElement.Q<ExtrasScreen>();
        }

        Modal = new();
    }

    public void AddError(string message)
    {
        ModalParent.Position(Position.Relative);
        float transitionDuration = 2f;

        Label error = new Label { text = message }
            .TextColor(Color.white)
            .Position(Position.Absolute)
            .Left(UiUtils.GetLengthPercentage(50))
            .Top(UiUtils.GetLengthPercentage(15))
            .FontSize(24)
            .TextOutline(Color.black, 2)
            .Translate(UiUtils.GetLengthPercentage(-50), 0);

        ModalParent.Add(error);

        DOTween
            .To(() => 1f, x => error.Opacity(x), 0f, transitionDuration)
            .SetEase(Ease.Linear)
            .OnComplete(() => ModalParent.Remove(error));
        DOTween
            .To(() => 15f, x => error.Top(UiUtils.GetLengthPercentage(x)), 14f, transitionDuration)
            .SetEase(Ease.Linear);
    }
}
