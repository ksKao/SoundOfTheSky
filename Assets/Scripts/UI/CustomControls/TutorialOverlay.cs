using System;
using System.Collections;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class TutorialOverlay : VisualElement
{
    // tutorial textbox
    private readonly VisualElement _tutorialTextboxContainer = new VisualElement()
        .Position(Position.Absolute)
        .BackgroundColor(Color.white)
        .TextColor(Color.black)
        .FlexColumn()
        .AlignItems(Align.FlexEnd)
        .Width(UiUtils.GetLengthPercentage(98))
        .Height(UiUtils.GetLengthPercentage(25))
        .MarginLeft(UiUtils.GetLengthPercentage(1))
        .MarginRight(UiUtils.GetLengthPercentage(1))
        .Padding(24)
        .FontSize(24)
        .ToggleBorder(true, Color.black);
    private readonly Label _tutorialTextboxLabel = new Label()
        .FlexGrow(1)
        .Width(UiUtils.GetLengthPercentage(100))
        .WhiteSpace(WhiteSpace.Normal);
    private readonly Button _tutorialTextboxButton = new() { text = "Next" };
    private Action _onNext = null;

    // focus
    private VisualElement _prevFocusedElement = null;
    private readonly Dictionary<Direction, VisualElement> _highlightOverlay = Enum.GetValues(
            typeof(Direction)
        )
        .Cast<Direction>()
        .ToDictionary(
            direction => direction,
            direction => new VisualElement()
                .Position(Position.Absolute)
                .BackgroundColor(direction == Direction.Center ? Color.clear : Color.black)
                .Opacity(direction == Direction.Center ? 1f : 0.98f)
        );
    private float _highlightOverlayPadding = 16;

    public TutorialOverlay()
    {
        _tutorialTextboxButton.clicked += () => _onNext?.Invoke();

        _tutorialTextboxContainer.Add(_tutorialTextboxLabel);
        _tutorialTextboxContainer.Add(_tutorialTextboxButton);
    }

    public void FocusElement(
        VisualElement element,
        string message,
        Action onNext,
        bool clickable = false,
        int padding = 8
    )
    {
        UnfocusElement(_prevFocusedElement);

        _prevFocusedElement = element;

        UiManager.Instance.ModalParent.Position(Position.Relative);
        foreach (VisualElement overlayBlock in _highlightOverlay.Values)
        {
            if (overlayBlock.parent != UiManager.Instance.ModalParent)
                UiManager.Instance.ModalParent.Add(overlayBlock);
        }

        _prevFocusedElement.RegisterCallback<GeometryChangedEvent>(GeometryChangedEventCallback);

        if (_tutorialTextboxContainer.parent != UiManager.Instance.ModalParent)
            UiManager.Instance.ModalParent.Add(_tutorialTextboxContainer);

        _tutorialTextboxButton.Display(clickable ? DisplayStyle.None : DisplayStyle.Flex);

        _tutorialTextboxLabel.text = message;
        _onNext = onNext;
        _highlightOverlayPadding = padding;

        _highlightOverlay[Direction.Center].UnregisterCallback<ClickEvent>(OnElementClick);

        if (clickable)
            _highlightOverlay[Direction.Center].RegisterCallback<ClickEvent>(OnElementClick);

        Button button = new();

        Refocus(_prevFocusedElement);
    }

    private void OnElementClick(ClickEvent e)
    {
        using (var newEvent = new NavigationSubmitEvent() { target = _prevFocusedElement })
        {
            _prevFocusedElement.SendEvent(newEvent);
            UiManager.Instance.StartCoroutine(OnNext());
        }
    }

    private IEnumerator OnNext()
    {
        yield return null; // wait for one frame before calling the on next function in order for the navigation submit event to be triggered first
        _onNext?.Invoke();
    }

    public void UnfocusElement(VisualElement element = null)
    {
        _prevFocusedElement?.UnregisterCallback<GeometryChangedEvent>(GeometryChangedEventCallback);
        _prevFocusedElement = null;

        element?.UnregisterCallback<GeometryChangedEvent>(GeometryChangedEventCallback);

        foreach (VisualElement overlayBlock in _highlightOverlay.Values)
        {
            if (overlayBlock.parent == UiManager.Instance.ModalParent)
                UiManager.Instance.ModalParent.Remove(overlayBlock);
        }

        if (_tutorialTextboxContainer.parent == UiManager.Instance.ModalParent)
            UiManager.Instance.ModalParent.Remove(_tutorialTextboxContainer);

        _tutorialTextboxLabel.text = "";
        _onNext = null;
    }

    private void GeometryChangedEventCallback(GeometryChangedEvent e)
    {
        Refocus(e.target as VisualElement);
    }

    private void Refocus(VisualElement e)
    {
        float screenWidth = UiManager.Instance.ModalParent.resolvedStyle.width; // technically is not screen width, because its bound as aspect ratio
        float screenHeight = UiManager.Instance.ModalParent.resolvedStyle.height;
        float x = e.worldBound.position.x - UiManager.Instance.ModalParent.worldBound.position.x;
        float y = e.worldBound.position.y - UiManager.Instance.ModalParent.worldBound.position.y;
        float width = e.resolvedStyle.width;
        float height = e.resolvedStyle.height;

        _highlightOverlay[Direction.Up]
            .Top(0)
            .Left(0)
            .Width(UiUtils.GetLengthPercentage(100))
            .Height(y - _highlightOverlayPadding);

        _highlightOverlay[Direction.Down]
            .Top(y + height + _highlightOverlayPadding)
            .Left(x - _highlightOverlayPadding)
            .Width(width + _highlightOverlayPadding * 2)
            .Height(screenHeight - y - height - _highlightOverlayPadding);

        _highlightOverlay[Direction.Left]
            .Top(y - _highlightOverlayPadding)
            .Left(0)
            .Width(x - _highlightOverlayPadding)
            .Height(screenHeight - y + _highlightOverlayPadding);

        _highlightOverlay[Direction.Right]
            .Top(y - _highlightOverlayPadding)
            .Left(x + width + _highlightOverlayPadding)
            .Width(screenWidth - x - width - _highlightOverlayPadding)
            .Height(screenHeight - y + _highlightOverlayPadding);

        _highlightOverlay[Direction.Center]
            .Top(y - _highlightOverlayPadding)
            .Left(x - _highlightOverlayPadding)
            .Width(width + _highlightOverlayPadding * 2)
            .Height(height + _highlightOverlayPadding * 2);

        // check if textbox will cover highlighted element, only need to check y axis since the width is 100% anyways
        // also check if top will be overlapped as well, meaning that if positioning the textbox at either top or bottom will both overlap, then prefer to position it at the bottom
        // this can happen if the highlighted element is very tall
        bool topOverlaps = y < _tutorialTextboxContainer.resolvedStyle.height + 16;
        bool bottomOverlaps = (
            y + height >= screenHeight - _tutorialTextboxContainer.resolvedStyle.height - 16
        );
        if (topOverlaps || (topOverlaps && bottomOverlaps))
            _tutorialTextboxContainer.Top(
                screenHeight - _tutorialTextboxContainer.resolvedStyle.height - 16
            );
        else
            _tutorialTextboxContainer.Top(16);
    }
}
