using System;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class TrainCard : VisualElement
{
    private static readonly Texture2D _trainCardBackground = UiUtils.LoadTexture(
        "train_upgrade_overview_background"
    );
    private static readonly Texture2D _buyButtonBackground = UiUtils.LoadTexture(
        "train_buy_button"
    );

    public event Action<Train> OnSelectClicked;

    private readonly Train _train;
    private readonly bool _selectMode = false;
    private readonly VisualElement _topContainer = new VisualElement()
        .FlexRow()
        .JustifyContent(Justify.SpaceBetween)
        .Width(UiUtils.GetLengthPercentage(100));
    private readonly Label _priceLabel = new();
    private Button _button = new();
    private readonly VisualElement _overlay = new VisualElement()
        .Position(Position.Absolute)
        .Left(0)
        .Top(0)
        .BackgroundColor(new Color(0, 0, 0, 0.5f))
        .Width(UiUtils.GetLengthPercentage(100))
        .Height(UiUtils.GetLengthPercentage(100))
        .BorderRadius(22);

    public TrainCard()
    {
        Debug.LogWarning($"Detected calling default constructor of {nameof(TrainCard)}.");
    }

    public TrainCard(Train train, float height, bool selectMode = false)
    {
        _train = train;
        _selectMode = selectMode;

        this.Height(height)
            .BackgroundImage(_trainCardBackground)
            .TextColor(UiUtils.darkBlueTextColor)
            .MarginBottom(20)
            .Padding(UiUtils.GetLengthPercentage(3))
            .FlexColumn()
            .AlignItems(Align.Center)
            .Position(Position.Relative);

        _topContainer.Add(new Label(train.trainSO.name.ToUpper()));
        _topContainer.Add(_priceLabel);
        _topContainer.Add(new VisualElement().Width(100)); // add an empty element to align items properly because the button is absolutely positioned

        Add(_topContainer);
        Add(new Image { sprite = train.trainSO.sprite }.Width(600).Height(100));
        Add(_overlay);
        Add(_button);

        Refresh();
    }

    public void Refresh()
    {
        Remove(_button);
        _button = new Button()
            .BackgroundImage(_buyButtonBackground)
            .BackgroundColor(Color.clear)
            .TextColor(Color.white)
            .Width(100)
            .Position(Position.Absolute)
            .Right(UiUtils.GetLengthPercentage(2.5f))
            .Top(25)
            .ToggleBorder(false);

        if (_selectMode)
        {
            _button.visible = UiManager.Instance.CityModeScreen.trainList.activeTrain != _train; // only want to hide button in select mode
            _overlay.visible = false;
            _priceLabel.text = "";
            _button.text = "SELECT";
            _button.clicked += () =>
            {
                OnSelectClicked.Invoke(_train);
            };
        }
        else
        {
            if (_train.unlocked)
            {
                _overlay.visible = false;
                _priceLabel.text = "";
                _button.text = "UPGRADE";
                _button.clicked += () =>
                {
                    UiManager.Instance.CityModeScreen.ChangeRightPanel(
                        new TrainUpgradePanel(_train)
                    );
                };
            }
            else
            {
                _overlay.visible = true;
                _priceLabel.text = $"${_train.trainSO.price}";
                _button.text = "BUY";
                _button.clicked += () =>
                {
                    if (
                        CityModeManager.Instance.GetMaterialValue(MaterialType.Payments)
                        < _train.trainSO.price
                    )
                    {
                        UiUtils.ShowError("You don't have enough payments to buy this train.");
                        return;
                    }

                    CityModeManager.Instance.IncrementMaterialValue(
                        MaterialType.Payments,
                        -_train.trainSO.price
                    );

                    _train.unlocked = true;
                    Refresh();
                };
            }
        }

        Add(_button);
    }
}
