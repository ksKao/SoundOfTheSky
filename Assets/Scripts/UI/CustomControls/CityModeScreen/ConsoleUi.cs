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
        .Width(UiUtils.GetLengthPercentage(100))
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
        .Width(UiUtils.GetLengthPercentage(100))
        .FontStyle(FontStyle.Bold);

    public ConsoleUi()
    {
        this.Position(Position.Absolute)
            .Width(UiUtils.GetLengthPercentage(50))
            .Height(UiUtils.GetLengthPercentage(50))
            .Top(UiUtils.GetLengthPercentage(50))
            .Left(UiUtils.GetLengthPercentage(50))
            .BackgroundColor(UiUtils.HexToRgb("#222222"))
            .Translate(UiUtils.GetLengthPercentage(-50), UiUtils.GetLengthPercentage(-50))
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
