using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class CampaignModeMenuButton : VisualElement
{
    public CampaignModeMenuButton()
    {
        this.Position(Position.Absolute)
            .Left(32)
            .Bottom(16)
            .FlexColumn()
            .AlignItems(Align.FlexStart)
            .Font("ronix")
            .Width(250)
            .Height(UiUtils.GetLengthPercentage(60));

        VisualElement menu = new VisualElement()
            .BackgroundColor(Color.black)
            .FlexGrow(1)
            .Width(UiUtils.GetLengthPercentage(100))
            .MarginBottom(16)
            .Opacity(0.93f)
            .BorderRadius(8)
            .FlexColumn()
            .AlignItems(Align.FlexStart)
            .Padding(24)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1)
            .Visible(false);

        Add(menu);

        Button saveButton = new Button { text = "Save" }
            .BackgroundColor(Color.clear)
            .FontSize(20)
            .TextColor(Color.white)
            .ToggleBorder(false);

        menu.Add(saveButton);

        saveButton.clicked += () =>
        {
            UiManager.Instance.Modal.Show(
                new SaveMenu(
                    "SAVE GAME",
                    CampaignModeManager.GetSaveFilePath,
                    UiManager.Instance.Modal.Close,
                    null,
                    null,
                    () =>
                    {
                        bool success = CampaignModeManager.Instance.SaveGame();

                        if (!success)
                            UiUtils.ShowError(
                                "Something went wrong while trying to save this game."
                            );
                        else
                        {
                            UiUtils.ShowError(
                                $"Game saved to file {PlayerPrefs.GetInt(SaveMenu.PLAYER_PREFS_SAVE_FILE_TO_LOAD_KEY) + 1}."
                            );
                            UiManager.Instance.Modal.Close();
                        }
                    }
                )
            );
        };

        Button settingsButton = new Button { text = "Settings" }
            .BackgroundColor(Color.clear)
            .FontSize(20)
            .TextColor(Color.white)
            .ToggleBorder(false);

        settingsButton.clicked += () =>
        {
            UiManager.Instance.Modal.Show(new SettingsMenu());
        };

        menu.Add(settingsButton);

        Button exitButton = new Button { text = "Exit" }
            .BackgroundColor(Color.clear)
            .FontSize(20)
            .TextColor(Color.white)
            .ToggleBorder(false);

        exitButton.clicked += () =>
        {
            SceneManager.LoadScene((int)Scene.MainMenu);
        };

        menu.Add(exitButton);

        VisualElement buttonContainer = new VisualElement()
            .Position(Position.Relative)
            .Width(96)
            .Height(32)
            .FlexRow()
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center);

        Add(buttonContainer);

        Button menuButton = new Button { text = "Menu" }
            .BackgroundColor(Color.clear)
            .TextColor(Color.white)
            .MarginTop(8)
            .MarginLeft(0)
            .MarginBottom(0)
            .MarginRight(0)
            .Padding(0)
            .ToggleBorder(false);

        menuButton.clicked += () =>
        {
            menu.visible = !menu.visible;
        };

        buttonContainer.Add(menuButton);

        buttonContainer.Add(
            new VisualElement()
                .Position(Position.Absolute)
                .Top(0)
                .Left(0)
                .Height(UiUtils.GetLengthPercentage(100))
                .Width(2)
                .BackgroundColor(Color.white)
        );

        buttonContainer.Add(
            new VisualElement()
                .Position(Position.Absolute)
                .Top(0)
                .Left(0)
                .Height(2)
                .Width(48)
                .BackgroundColor(Color.white)
        );
    }
}
