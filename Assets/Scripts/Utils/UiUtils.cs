using UnityEngine;
using UnityEngine.UIElements;

public static class UiUtils
{
    public static readonly Color darkBlueTextColor = HexToRgb("#2c3064");
    public static readonly Color semiTransparentBlackColor = new(0, 0, 0, 0.9f);

    public static Length GetLengthPercentage(float percentage)
    {
        return new Length() { unit = LengthUnit.Percent, value = percentage };
    }

    public static Texture2D LoadTexture(string fileName, Scene scene = Scene.CityMode)
    {
        return Resources.Load<Texture2D>($"Images/{scene}/{fileName}");
    }

    public static Sprite LoadSprite(string fileName, Scene scene = Scene.CityMode)
    {
        return Resources.Load<Sprite>($"Images/{scene}/{fileName}");
    }

    public static VectorImage LoadVector(string fileName, Scene scene = Scene.CityMode)
    {
        return Resources.Load<VectorImage>($"Images/{scene}/{fileName}");
    }

    public static Color HexToRgb(string hex)
    {
        if (hex.StartsWith("#"))
            hex = hex[1..];

        float r =
            int.Parse(hex.Substring(0, 2), System.Globalization.NumberStyles.HexNumber) / 255f;
        float g =
            int.Parse(hex.Substring(2, 2), System.Globalization.NumberStyles.HexNumber) / 255f;
        float b =
            int.Parse(hex.Substring(4, 2), System.Globalization.NumberStyles.HexNumber) / 255f;

        return new(r, g, b);
    }

    public static void ShowError(string message)
    {
        if (UiManager.Instance == null)
            return;

        UiManager.Instance.AddError(message);
    }
}
