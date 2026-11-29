using System;
using System.Collections.Generic;
using System.IO;
using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

[UxmlElement]
public partial class SaveMenu : VisualElement
{
    public const string PLAYER_PREFS_SAVE_FILE_TO_LOAD_KEY = "saveFileToLoad";

    private int _selectedIndex = -1;
    private readonly Action _onLoad = null;
    private readonly Action _onSave = null;
    private readonly Label _titleLabel = new Label().TextAlign(TextAnchor.MiddleCenter);
    private readonly List<Label> _saveFileLabels = new(5);
    private readonly Button _loadButton = new Button { text = "LOAD" }
        .BackgroundColor(Color.clear)
        .BorderWidth(0)
        .Display(DisplayStyle.None);
    private readonly Button _saveButton = new Button { text = "SAVE" }
        .BackgroundColor(Color.clear)
        .BorderWidth(0)
        .Display(DisplayStyle.None);
    private readonly Button _deleteButton = new Button { text = "DELETE" }
        .BackgroundColor(Color.clear)
        .BorderWidth(0)
        .Display(DisplayStyle.None);

    public int SelectedIndex
    {
        get => _selectedIndex;
        set
        {
            for (int i = 0; i < _saveFileLabels.Count; i++)
            {
                _saveFileLabels[i].text = value == i ? $"<u>SAVE {i + 1}</u>" : $"SAVE {i + 1}";
            }

            _selectedIndex = value;

            if (value < 0 || value > 4)
            {
                _loadButton.Display(DisplayStyle.None);
                _saveButton.Display(DisplayStyle.None);
                _deleteButton.Display(DisplayStyle.None);
            }
            else
            {
                _loadButton.Display(_onLoad is null ? DisplayStyle.None : DisplayStyle.Flex);
                _saveButton.Display(_onSave is null ? DisplayStyle.None : DisplayStyle.Flex);
                _deleteButton.Display(DisplayStyle.Flex);
            }
        }
    }

    public SaveMenu()
    {
        Debug.LogWarning($"Detected calling default constructor of {nameof(SaveMenu)}");
    }

    public SaveMenu(
        string title,
        Func<int, string> getSaveFilePath,
        Action onCancel = null,
        Action onNew = null,
        Action onLoad = null,
        Action onSave = null
    )
    {
        _onLoad = onLoad;
        _onSave = onSave;

        this.FlexColumn()
            .JustifyContent(Justify.SpaceAround)
            .Font("ronix")
            .TextColor(Color.white)
            .BackgroundColor(UiUtils.semiTransparentBlackColor)
            .MinHeight(UiUtils.GetLengthPercentage(50))
            .Width(StyleKeyword.Auto)
            .PaddingLeft(16)
            .PaddingRight(16)
            .BorderRadius(8);

        VisualElement topContainer = new VisualElement()
            .FlexColumn()
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .Width(UiUtils.GetLengthPercentage(100))
            .MarginTop(16)
            .MarginBottom(24);

        // title
        _titleLabel.text = title.ToUpper();
        topContainer.Add(_titleLabel);

        if (onCancel is not null)
        {
            Button cancelButton = new Button { text = "Cancel" }
                .BackgroundColor(Color.clear)
                .BorderWidth(0);

            cancelButton.clicked += () =>
            {
                onCancel();
            };

            topContainer.Add(cancelButton);
        }

        if (onNew is not null)
        {
            Button newSaveFileButton = new Button { text = "New" }
                .BackgroundColor(Color.clear)
                .BorderWidth(0);

            newSaveFileButton.clicked += () =>
            {
                PlayerPrefs.SetInt(PLAYER_PREFS_SAVE_FILE_TO_LOAD_KEY, -1);
                PlayerPrefs.Save();
                onNew();
            };

            topContainer.Add(newSaveFileButton);
        }

        _deleteButton.clicked += () =>
        {
            UiManager.Instance.Modal.ShowConfirmation(
                "Are you sure you want to delete this save file? This action cannot be reverted.",
                () =>
                {
                    File.Delete(getSaveFilePath(SelectedIndex));
                    UiManager.Instance.Modal.Show(
                        new SaveMenu(title, getSaveFilePath, onCancel, onNew, onLoad, onSave)
                    );
                },
                () =>
                {
                    UiManager.Instance.Modal.Show(
                        new SaveMenu(title, getSaveFilePath, onCancel, onNew, onLoad, onSave)
                    );
                }
            );
        };

        if (_onLoad is not null)
            _loadButton.clicked += () =>
            {
                PlayerPrefs.SetInt(PLAYER_PREFS_SAVE_FILE_TO_LOAD_KEY, SelectedIndex);
                _onLoad?.Invoke();
            };

        if (_onSave is not null)
            _saveButton.clicked += () =>
            {
                PlayerPrefs.SetInt(PLAYER_PREFS_SAVE_FILE_TO_LOAD_KEY, SelectedIndex);
                _onSave?.Invoke();
            };

        topContainer.Add(_loadButton);
        topContainer.Add(_saveButton);
        topContainer.Add(_deleteButton);

        VisualElement bottomContainer = new VisualElement()
            .FlexColumn()
            .JustifyContent(Justify.Center)
            .AlignItems(Align.Center)
            .Width(UiUtils.GetLengthPercentage(100));

        for (int i = 0; i < 5; i++)
        {
            Button saveFileButton = new Button()
                .MarginBottom(8)
                .BackgroundColor(Color.clear)
                .BorderWidth(0)
                .Padding(4);
            saveFileButton.SetEnabled(
                (File.Exists(getSaveFilePath(i)) && _onLoad is not null) || _onSave is not null
            );
            Label saveFileButtonLabel = new($"SAVE {i + 1}");
            saveFileButton.Add(saveFileButtonLabel);
            int thisButtonIndex = i;

            saveFileButton.clicked += () =>
            {
                SelectedIndex = thisButtonIndex;
            };

            _saveFileLabels.Add(saveFileButtonLabel);
            bottomContainer.Add(saveFileButton);
        }

        Add(topContainer);
        Add(bottomContainer);
    }
}
