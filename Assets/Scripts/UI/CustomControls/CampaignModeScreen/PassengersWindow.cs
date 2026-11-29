using System;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class PassengersWindow : VisualElement
{
    public readonly VisualElement modal = new VisualElement()
        .Position(Position.Absolute)
        .Top(0)
        .Left(0)
        .Width(UiUtils.GetLengthPercentage(85))
        .Height(UiUtils.GetLengthPercentage(85))
        .BackgroundImage(UiUtils.LoadTexture("passenger_window_background", Scene.CampaignMode))
        .ToggleBorder(true, Color.white)
        .BorderWidth(1);

    private readonly VisualElement _passengersContainer = new VisualElement()
        .FlexRow()
        .JustifyContent(Justify.SpaceBetween)
        .FlexWrap(Wrap.Wrap)
        .FlexGrow(1);

    public PassengersWindow()
    {
        this.BackgroundImage(
                UiUtils.LoadTexture("passenger_window_background", Scene.CampaignMode)
            )
            .Position(Position.Absolute)
            .Width(UiUtils.GetLengthPercentage(20))
            .Height(UiUtils.GetLengthPercentage(80))
            .Top(32)
            .Left(32);

        VisualElement modalContentContainer = new VisualElement()
            .Position(Position.Relative)
            .Width(UiUtils.GetLengthPercentage(100))
            .Height(UiUtils.GetLengthPercentage(100))
            .FlexRow()
            .PaddingLeft(96)
            .PaddingTop(16);

        modal.Add(modalContentContainer);

        modalContentContainer.Add(
            new VisualElement()
                .Position(Position.Absolute)
                .Top(0)
                .Left(0)
                .BackgroundColor(Color.black)
                .Opacity(0.95f)
                .Width(UiUtils.GetLengthPercentage(100))
                .Height(UiUtils.GetLengthPercentage(100))
        );

        modalContentContainer.Add(_passengersContainer);

        modalContentContainer.Add(
            new VisualElement()
                .BackgroundImage(UiUtils.LoadTexture("status_guide", Scene.CampaignMode))
                .Width(UiUtils.GetLengthPercentage(20))
                .MarginRight(32)
                .MarginLeft(32)
                .BackgroundSize(BackgroundSizeType.Contain)
                .BackgroundPositionY(BackgroundPositionKeyword.Top)
        );

        RegisterCallback<ClickEvent>(
            (e) =>
            {
                UiManager.Instance.Modal.Show(modal);
                Refresh();
            }
        );
    }

    public void Refresh()
    {
        _passengersContainer.Clear();

        foreach ((string name, PassengerStatus status) in CampaignModeManager.Instance.Passengers)
        {
            VisualElement container = new VisualElement()
                .FlexColumn()
                .AlignItems(Align.Center)
                .JustifyContent(Justify.Center)
                .Width(UiUtils.GetLengthPercentage(18))
                .Height(UiUtils.GetLengthPercentage(25));

            VisualElement aspectRatioContainer = new VisualElement()
                .FlexGrow(1)
                .MarginBottom(8)
                .Width(UiUtils.GetLengthPercentage(100))
                .FlexRow()
                .JustifyContent(Justify.Center)
                .AlignItems(Align.Center);

            AspectRatio aspectRatio = new AspectRatio
            {
                WidthRatio = 1,
                HeightRatio = 1,
                modifyParentStyle = false,
            }.Position(Position.Relative);

            aspectRatio.Add(
                new VisualElement()
                    .BackgroundImage(UiUtils.LoadTexture("passenger_icon", Scene.CampaignMode))
                    .Width(UiUtils.GetLengthPercentage(100))
                    .Height(UiUtils.GetLengthPercentage(100))
            );

            if (status == PassengerStatus.Hypothermic)
                aspectRatio.Add(
                    new VisualElement()
                        .Position(Position.Absolute)
                        .BackgroundColor(Color.black)
                        .Opacity(0.85f)
                        .Top(0)
                        .Left(0)
                        .Width(UiUtils.GetLengthPercentage(100))
                        .Height(UiUtils.GetLengthPercentage(100))
                );

            aspectRatioContainer.Add(aspectRatio);

            container.Add(aspectRatioContainer);

            container.Add(
                new Label { text = status == PassengerStatus.Hypothermic ? $"<s>{name}</s>" : name }
                    .TextColor(Color.white)
                    .Padding(0)
                    .MarginTop(0)
                    .MarginBottom(4)
                    .MarginLeft(0)
                    .MarginRight(0)
            );

            Label statusLabel = new Label { text = status.ToString() }
                .TextColor(Passenger.StatusToColor(status))
                .Padding(0)
                .MarginTop(0)
                .MarginBottom(16)
                .MarginLeft(0)
                .MarginRight(0);

            container.Add(statusLabel);

            if (status == PassengerStatus.Hypothermic)
                statusLabel.visible = false;

            _passengersContainer.Add(container);
        }
    }
}
