using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UIElements;

[UxmlElement]
public partial class ExtrasButtonGroup : VisualElement
{
    private readonly Button _bonusButton = CreateButton("Bonus", "#263c52");
    private readonly Button _journalButton = CreateButton("Journal", "#263c52");
    private readonly Button _backButton = CreateButton("Back", "#57636f");

    public ExtrasButtonGroup()
    {
        this.FlexColumn().Width(200).Position(Position.Absolute).Bottom(16).Left(16);

        Add(_bonusButton);
        Add(_journalButton);
        Add(_backButton);

        _bonusButton.clicked += () =>
        {
            UiManager.Instance.ExtrasScreen.SwitchToSaveFileView();
        };

        _journalButton.clicked += () =>
        {
            UiManager.Instance.ExtrasScreen.SwitchToJournalSelectView();
        };

        _backButton.clicked += () =>
        {
            SceneManager.LoadScene((int)Scene.MainMenu);
        };
    }

    private static Button CreateButton(string text, string bgColorHex)
    {
        Button button = new Button { text = text }
            .BorderRadius(8)
            .MarginBottom(8)
            .BackgroundColor(UiUtils.HexToRgb(bgColorHex))
            .TextColor(Color.white)
            .FontSize(12)
            .BorderWidth(1)
            .ToggleBorder(true, Color.white);

        return button;
    }
}
