using System;
using System.Linq;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class Modal : VisualElement
{
    private VisualElement _modalContent = null;
    private readonly VisualElement _backdrop = null;

    public Modal()
    {
        _backdrop = new VisualElement()
            .Position(Position.Absolute)
            .WidthPercent(100)
            .HeightPercent(100)
            .BackgroundColor(new Color(0, 0, 0, 0.8f));

        _backdrop.RegisterCallback<ClickEvent>(
            (e) =>
            {
                Close();
            }
        );
    }

    public void Show(VisualElement content)
    {
        UiManager.Instance.ModalParent.Position(Position.Relative);

        if (!UiManager.Instance.ModalParent.Children().Contains(_backdrop))
            UiManager.Instance.ModalParent.Add(_backdrop);

        if (UiManager.Instance.ModalParent.Children().Contains(_modalContent)) // if the old content is already there, remove it to be replaced by the new content
            UiManager.Instance.ModalParent.Remove(_modalContent);

        content
            .Position(Position.Absolute)
            .TranslatePercent(-50, -50)
            .TopPercent(50)
            .LeftPercent(50);
        _modalContent = content;

        UiManager.Instance.ModalParent.Add(content);
    }

    public void ShowConfirmation(
        string message,
        Action onConfirm = null,
        Action onCancel = null,
        string confirmText = "Confirm",
        string cancelText = "Cancel"
    )
    {
        VisualElement modal = new VisualElement()
            .BackgroundColor(UiUtils.semiTransparentBlackColor)
            .TextColor(Color.white)
            .BorderRadius(8)
            .FlexColumn()
            .AlignItems(Align.Center)
            .JustifyContent(Justify.SpaceEvenly)
            .WidthPercent(40)
            .MinHeightPercent(20)
            .PaddingLeftPercent(10)
            .PaddingRightPercent(10);

        Label messageLabel = new Label(message)
            .WhiteSpace(WhiteSpace.Normal)
            .TextAlign(TextAnchor.MiddleCenter);

        modal.Add(messageLabel);

        VisualElement buttonsContainer = new VisualElement()
            .FlexRow()
            .WidthPercent(100)
            .JustifyContent(Justify.SpaceBetween);

        Button cancelButton = new Button { text = cancelText }.FlexGrow(1).MarginRight(16);

        cancelButton.clicked += () =>
        {
            Close();
            onCancel?.Invoke();
        };

        Button confirmButton = new Button { text = confirmText }.FlexGrow(1).MarginLeft(16);

        confirmButton.clicked += () =>
        {
            Close();
            onConfirm?.Invoke();
        };

        buttonsContainer.Add(cancelButton);
        buttonsContainer.Add(confirmButton);

        modal.Add(buttonsContainer);

        Show(modal);
    }

    public void Close()
    {
        UiManager.Instance.ModalParent.Remove(_backdrop);
        UiManager.Instance.ModalParent.Remove(_modalContent);
    }
}
