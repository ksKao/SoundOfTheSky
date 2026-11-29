using System.Collections.Generic;
using UnityEngine; // This is needed here for Application.Quit, otherwise the build will fail
using UnityEngine.SceneManagement;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class MainMenuScreen : VisualElement
{
    private readonly SaveMenu _saveMenu;
    public MainMenuScreen()
    {
        this.Position(Position.Relative)
            .Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
            .Display(DisplayStyle.Flex)
            .JustifyContent(Justify.FlexEnd)
            .Font("ronix")
            .BackgroundImage(UiUtils.LoadTexture("background", Scene.MainMenu));

        Button visualNovelButton = new() { text = "Visual Novel" };
        visualNovelButton.ApplyCommonMenuButtonStyle();

        Button extrasButton = new() { text = "Extras" };
        extrasButton.ApplyCommonMenuButtonStyle();

        Button settingsButton = new() { text = "Settings" };
        settingsButton.ApplyCommonMenuButtonStyle();

        Button followUsButton = new() { text = "Follow Us" };
        followUsButton.ApplyCommonMenuButtonStyle();

        Button quitButton = new() { text = "Quit" };
        quitButton.ApplyCommonMenuButtonStyle();

        _saveMenu = new(
            title: "Visual Novel",
            getSaveFilePath: StoryModeManager.GetSaveFilePath,
            onLoad: () => SceneManager.LoadScene((int)Scene.StoryMode),
            onNew: () => SceneManager.LoadScene((int)Scene.StoryMode),
            onCancel: () => _saveMenu.Display(DisplayStyle.None)
        );
        _saveMenu.Display(DisplayStyle.None).MarginBottom(16).BackgroundColor(new Color(0, 0, 0, 0.7f));

        quitButton.clicked += () =>
        {
#if UNITY_EDITOR
            UnityEditor.EditorApplication.isPlaying = false;
#else
            Application.Quit();
#endif
        };

        visualNovelButton.clicked += () =>
        {
            _saveMenu.Display(DisplayStyle.Flex);
        };

        extrasButton.clicked += () =>
        {
            SceneManager.LoadScene((int)Scene.Extras);
        };

        VisualElement bottomRightContainer = new VisualElement()
            .Position(Position.Absolute)
            .Right(16)
            .Bottom(16)
            .Width(UiUtils.GetLengthPercentage(15))
            .FlexColumn();

        Add(bottomRightContainer);
        bottomRightContainer.Add(_saveMenu);

        VisualElement buttonsContainer = new VisualElement()
            .FlexColumn()
            .BackgroundColor(new Color(0, 0, 0, 0.7f))
            .BorderRadius(8)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);
        bottomRightContainer.Add(buttonsContainer);

        buttonsContainer.Add(CreateButtonGroup(visualNovelButton));
        buttonsContainer.Add(CreateButtonGroup(extrasButton, settingsButton));
        buttonsContainer.Add(CreateButtonGroup(followUsButton, quitButton));

        List<Button> buttons = buttonsContainer.Query<Button>().ToList();

        foreach (Button button in buttons)
        {
            button.BackgroundColor(new Color(0, 0, 0, 0)).PaddingTop(8).PaddingBottom(8);
        }
    }

    private VisualElement CreateButtonGroup(params Button[] buttons)
    {
        VisualElement buttonGroup = new VisualElement().MarginTop(16).MarginBottom(16);

        foreach (Button button in buttons)
        {
            buttonGroup.Add(button);
        }

        return buttonGroup;
    }
}
