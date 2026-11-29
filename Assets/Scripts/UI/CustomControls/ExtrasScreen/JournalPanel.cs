using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class JournalPanel : VisualElement
{
    private readonly Label _label = new Label()
        .TextColor(Color.white)
        .Font("myriad_pro")
        .WhiteSpace(WhiteSpace.Normal);

    public JournalPanel()
    {
        this.Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
            .Position(Position.Relative)
            .FlexDirection(FlexDirection.Row)
            .JustifyContent(Justify.FlexStart)
            .AlignItems(Align.FlexEnd)
            .PaddingLeft(16)
            .PaddingRight(16)
            .PaddingTop(20)
            .PaddingBottom(16);

        ScrollView panel = new ScrollView(ScrollViewMode.Vertical)
            .Position(Position.Relative)
            .BackgroundColor(UiUtils.HexToRgb("#263c52"))
            .Width(UiUtils.GetLengthPercentage(90))
            .Height(UiUtils.GetLengthPercentage(100))
            .Padding(16);

        Image image = new Image { sprite = UiUtils.LoadSprite("journal_portrait", Scene.Extras) }
            .Position(Position.Absolute)
            .Bottom(0)
            .Left(UiUtils.GetLengthPercentage(77))
            .Width(UiUtils.GetLengthPercentage(24))
            .Height(UiUtils.GetLengthPercentage(75));

        Add(panel);
        Add(image);

        Button closeButton = new Button()
            .Position(Position.Absolute)
            .Top(0)
            .Right(0)
            .BackgroundColor(new Color(0, 0, 0, 0))
            .BackgroundImage(new StyleBackground(UiUtils.LoadVector("x", Scene.Extras)))
            .ToggleBorder(false);
        closeButton.clicked += () =>
        {
            UiManager.Instance.ExtrasScreen.SwitchToMenuView();
        };

        panel.Add(_label);
        panel.Add(closeButton);
    }

    public void SetText(string text)
    {
        _label.text = text;
    }
}
