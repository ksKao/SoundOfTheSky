using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UIElements;

[UxmlElement]
public partial class CampaignModeCrewContainer : VisualElement
{
    public static readonly string[] crewImages = { "farin_head", "olivia_head", "cooper_head", "samson_head", "owen_head" };
    public static readonly Color backgroundColor = UiUtils.HexToRgb("#384246");
    public List<CrewCooldownIndicator> cooldownIndicators = new();

    public CampaignModeCrewContainer()
    {
        this.Height(UiUtils.GetLengthPercentage(95))
            .Width(150)
            .BackgroundColor(backgroundColor)
            .AlignSelf(Align.Center)
            .MarginLeft(12)
            .BorderRadius(8)
            .FlexColumn()
            .JustifyContent(Justify.SpaceEvenly)
            .AlignItems(Align.FlexStart)
            .ToggleBorder(true, Color.white)
            .BorderWidth(1);

        foreach (string image in crewImages)
        {
            VisualElement imageContainer = new VisualElement()
                .Position(Position.Relative)
                .Width(UiUtils.GetLengthPercentage(100))
                .Height(100);

            imageContainer.Add(
                new Image { sprite = UiUtils.LoadSprite(image, Scene.CampaignMode) }
                    .Width(100)
                    .Height(100)
                    .MarginLeft(8)
            );

            CrewCooldownIndicator cooldownContainer = new();
            imageContainer.Add(cooldownContainer);

            cooldownIndicators.Add(cooldownContainer);

            Add(imageContainer);
        }
    }

    public void RefreshCooldown()
    {
        for (int i = 0; i < CampaignModeManager.Instance.CrewCooldowns.Length; i++)
        {
            cooldownIndicators[i].NumberLabel.text = CampaignModeManager
                .Instance.CrewCooldowns[i]
                .ToString();
        }
    }
}
