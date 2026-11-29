using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

public interface PauseMenuScreen
{
    string GetSaveFilePath(int index);
    bool OnSave();
    void DisableScreenInput();
    void EnableScreenInput();
}

[UxmlElement]
public partial class PauseMenu : VisualElement
{
    public PauseMenu() =>
        Debug.LogWarning($"Detected calling the default constructor of {nameof(PauseMenu)}");

    public PauseMenu(PauseMenuScreen screen)
    {
        this.FlexColumn()
            .JustifyContent(Justify.Center)
            .Width(UiUtils.GetLengthPercentage(30))
            .AlignItems(Align.Center)
            .Font("ronix");

        Button mainMenuButton = new Button { text = "MAIN MENU" }
            .Width(UiUtils.GetLengthPercentage(100))
            .ApplyCommonMenuButtonStyle();

        mainMenuButton.clicked += () =>
        {
            SceneManager.LoadScene((int)Scene.MainMenu);
        };

        Button saveGameButton = new Button { text = "SAVE GAME" }
            .Width(UiUtils.GetLengthPercentage(100))
            .ApplyCommonMenuButtonStyle();

        saveGameButton.clicked += () =>
        {
            UiManager.Instance.Modal.Show(
                new SaveMenu(
                    "SAVE GAME",
                    screen.GetSaveFilePath,
                    () => UiManager.Instance.Modal.Show(this),
                    null,
                    null,
                    () =>
                    {
                        bool success = screen.OnSave();

                        if (!success)
                            UiUtils.ShowError(
                                "Something went wrong while trying to save this game."
                            );
                        else
                        {
                            UiUtils.ShowError(
                                $"Game saved to file {PlayerPrefs.GetInt(SaveMenu.PLAYER_PREFS_SAVE_FILE_TO_LOAD_KEY) + 1}."
                            );
                            UiManager.Instance.Modal.Show(this);
                        }
                    }
                )
            );
        };

        Button settingsButton = new Button { text = "SETTINGS" }
            .Width(UiUtils.GetLengthPercentage(100))
            .ApplyCommonMenuButtonStyle();

        settingsButton.clicked += () =>
        {
            UiManager.Instance.Modal.Show(new SettingsMenu());
        };

        Add(mainMenuButton);
        Add(saveGameButton);
        Add(settingsButton);

        RegisterCallback<AttachToPanelEvent>(
            (e) =>
            {
                screen.DisableScreenInput();
                InputManager.Instance.InputAction.Menu.Enable();
                InputManager.Instance.InputAction.Menu.CloseMenu.performed += OnClose;
            }
        );

        RegisterCallback<DetachFromPanelEvent>(
            (e) =>
            {
                screen.EnableScreenInput();
                InputManager.Instance.InputAction.Menu.CloseMenu.performed -= OnClose;
                InputManager.Instance.InputAction.Menu.Disable();
            }
        );
    }

    private void OnClose(UnityEngine.InputSystem.InputAction.CallbackContext ctx)
    {
        UiManager.Instance.Modal.Close();
    }
}
