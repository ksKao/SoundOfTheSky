using System;
using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class ConsoleUi : VisualElement
{
    public readonly ScrollView outputContainer = new ScrollView { mode = ScrollViewMode.Vertical }
        .FlexColumn()
        .FlexGrow(1)
        .WidthPercent(100)
        .PaddingLeft(12)
        .PaddingRight(12);

    public readonly TextField textField = new TextField
    {
        textEdition =
        {
            placeholder = "Enter \"help\" to get a list of command",
            hidePlaceholderOnFocus = true,
        },
    }
        .Height(36)
        .WidthPercent(100)
        .FontStyle(FontStyle.Bold);

    public ConsoleUi()
    {
        this.Position(Position.Absolute)
            .WidthPercent(50)
            .HeightPercent(50)
            .TopPercent(50)
            .LeftPercent(50)
            .BackgroundColor(UiUtils.HexToRgb("#222222"))
            .TranslatePercent(-50, -50)
            .FlexColumn()
            .Font("jetbrains_mono");

        Add(outputContainer);

        Add(textField);
    }

    public void AddOutput(string message, ConsoleOutputLevel consoleOutputLevel)
    {
        Label output = new Label { text = message }
            .WhiteSpace(WhiteSpace.Normal)
            .TextColor(
                consoleOutputLevel switch
                {
                    ConsoleOutputLevel.Error => Color.red,
                    ConsoleOutputLevel.Info => Color.white,
                    ConsoleOutputLevel.Success => Color.green,
                    _ => throw new NotImplementedException("Invalid console output level"),
                }
            );
        outputContainer.Add(output);
    }
}
