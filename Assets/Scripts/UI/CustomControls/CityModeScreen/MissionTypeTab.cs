using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class MissionTypeTab : VisualElement
{
    private const string NON_ACTIVE_BUTTON_TEXT_COLOR_HEX_CODE = "#74def4";

    public static Action<Tab, Tab> OnMissionTabChanged;

    private readonly Color _nonActiveButtonTextColor = UiUtils.HexToRgb(
        NON_ACTIVE_BUTTON_TEXT_COLOR_HEX_CODE
    );
    private readonly List<(VisualElement backdrop, Button tabButton)> _tabElements = new();
    private readonly Button _refreshButton = new Button { text = "REFRESH (1200 payments)" }
        .TextAlign(TextAnchor.MiddleLeft)
        .Margin(0)
        .BackgroundColor(Color.clear)
        .TextColor(UiUtils.HexToRgb(NON_ACTIVE_BUTTON_TEXT_COLOR_HEX_CODE))
        .ToggleBorder(false);
    private readonly Button _citiesButton = new Button { text = "Cities" }
        .TextAlign(TextAnchor.MiddleLeft)
        .Margin(0)
        .BackgroundColor(Color.clear)
        .TextColor(UiUtils.HexToRgb(NON_ACTIVE_BUTTON_TEXT_COLOR_HEX_CODE))
        .ToggleBorder(false);
    private MissionType _activeTab = MissionType.Rescue;

    public MissionType ActiveTab => _activeTab;

    public MissionTypeTab()
    {
        this.FlexRow()
            .BackgroundImage(UiUtils.LoadTexture("mission_type_tab_background"))
            .AlignItems(Align.Center)
            .PaddingLeft(10)
            .PaddingRight(10);

        List<MissionType> missionTypes = Enum.GetValues(typeof(MissionType))
            .Cast<MissionType>()
            .ToList();
        _tabElements.Capacity = missionTypes.Count;

        Add(CreateSeparator());

        foreach (MissionType missionType in missionTypes)
        {
            VisualElement singleTabContainer = new VisualElement().Position(Position.Relative);

            Button tab = new Button { text = missionType.ToString().ToUpper() }
                .BackgroundColor(Color.clear)
                .ToggleBorder(false);
            tab.clicked += () =>
            {
                _activeTab = missionType;
                UiManager.Instance.CityModeScreen.RefreshMissionList(missionType);
                RefreshTabHighlight();
            };

            VisualElement tabBackdrop = new VisualElement()
                .Position(Position.Absolute)
                .Top(UiUtils.GetLengthPercentage(50))
                .Left(0)
                .Height(UiUtils.GetLengthPercentage(50))
                .Width(UiUtils.GetLengthPercentage(100))
                .Translate(0, UiUtils.GetLengthPercentage(-50));

            _tabElements.Add((tabBackdrop, tab));
            singleTabContainer.Add(tabBackdrop);
            singleTabContainer.Add(tab);
            Add(singleTabContainer);
            Add(CreateSeparator());
        }

        GenerateRefreshButton();
        GenerateCitiesButton();
    }

    public void RefreshTabHighlight()
    {
        for (int i = 0; i < _tabElements.Count; i++)
        {
            if (i == (int)ActiveTab)
            {
                _tabElements[i].backdrop.BackgroundColor(UiUtils.HexToRgb("#183361"));
                _tabElements[i].tabButton.TextColor(Color.white);
            }
            else
            {
                _tabElements[i].backdrop.BackgroundColor(Color.clear);
                _tabElements[i].tabButton.TextColor(_nonActiveButtonTextColor);
            }
        }
    }

    private VisualElement CreateSeparator()
    {
        VisualElement separator = new VisualElement()
            .Height(UiUtils.GetLengthPercentage(65))
            .Width(3)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);

        return separator;
    }

    private void GenerateRefreshButton()
    {
        _refreshButton.clicked += () =>
        {
            if (CityModeManager.Instance.GetMaterialValue(MaterialType.Payments) < 1200)
            {
                UiUtils.ShowError("Not enough payments");
                return;
            }

            CityModeManager.Instance.IncrementMaterialValue(MaterialType.Payments, -1200);
            CityModeManager.Instance.RefreshAllMissions();
        };

        Add(_refreshButton);
        Add(CreateSeparator());
    }

    private void GenerateCitiesButton()
    {
        _citiesButton.clicked += () =>
        {
            UiManager.Instance.CityModeScreen.ChangeRightPanel(
                UiManager.Instance.CityModeScreen.map
            );
        };

        Add(_citiesButton);
        Add(CreateSeparator());
    }
}
