using UnityEngine;
using UnityEngine.TextCore.Text;
using UnityEngine.UIElements;

public static class VisualElementBuilder
{
    public static T Name<T>(this T element, string name)
        where T : VisualElement
    {
        element.name = name;
        return element;
    }

    public static T Visible<T>(this T element, bool visible)
        where T : VisualElement
    {
        element.visible = visible;
        return element;
    }

    public static T Position<T>(this T element, Position position)
        where T : VisualElement
    {
        element.style.position = position;
        return element;
    }

    public static T Width<T>(this T element, StyleLength width)
        where T : VisualElement
    {
        element.style.width = width;
        return element;
    }

    public static T WidthPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Width(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Height<T>(this T element, StyleLength height)
        where T : VisualElement
    {
        element.style.height = height;
        return element;
    }

    public static T HeightPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Height(UiUtils.GetLengthPercentage(percentage));
    }

    public static T MinWidth<T>(this T element, StyleLength width)
        where T : VisualElement
    {
        element.style.minWidth = width;
        return element;
    }

    public static T MinWidthPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MinWidth(UiUtils.GetLengthPercentage(percentage));
    }

    public static T MinHeight<T>(this T element, StyleLength height)
        where T : VisualElement
    {
        element.style.minHeight = height;
        return element;
    }

    public static T MinHeightPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MinHeight(UiUtils.GetLengthPercentage(percentage));
    }

    public static T MaxWidth<T>(this T element, StyleLength width)
        where T : VisualElement
    {
        element.style.maxWidth = width;
        return element;
    }

    public static T MaxWidthPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MaxWidth(UiUtils.GetLengthPercentage(percentage));
    }

    public static T MaxHeight<T>(this T element, StyleLength height)
        where T : VisualElement
    {
        element.style.maxHeight = height;
        return element;
    }

    public static T MaxHeightPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MaxHeight(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Top<T>(this T element, StyleLength top)
        where T : VisualElement
    {
        element.style.top = top;
        return element;
    }

    public static T TopPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Top(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Left<T>(this T element, StyleLength left)
        where T : VisualElement
    {
        element.style.left = left;
        return element;
    }

    public static T LeftPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Left(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Right<T>(this T element, StyleLength right)
        where T : VisualElement
    {
        element.style.right = right;
        return element;
    }

    public static T RightPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Right(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Bottom<T>(this T element, StyleLength bottom)
        where T : VisualElement
    {
        element.style.bottom = bottom;
        return element;
    }

    public static T BottomPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Bottom(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Margin<T>(this T element, StyleLength all)
        where T : VisualElement
    {
        element.style.marginTop = all;
        element.style.marginBottom = all;
        element.style.marginLeft = all;
        element.style.marginRight = all;
        return element;
    }

    public static T MarginPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Margin(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Margin<T>(this T element, StyleLength vertical, StyleLength horizontal)
        where T : VisualElement
    {
        element.style.marginTop = vertical;
        element.style.marginBottom = vertical;
        element.style.marginLeft = horizontal;
        element.style.marginRight = horizontal;
        return element;
    }

    public static T MarginPercent<T>(
        this T element,
        float verticalPercentage,
        float horizontalPercentage
    )
        where T : VisualElement
    {
        return element.Margin(
            UiUtils.GetLengthPercentage(verticalPercentage),
            UiUtils.GetLengthPercentage(horizontalPercentage)
        );
    }

    public static T MarginTop<T>(this T element, StyleLength margin)
        where T : VisualElement
    {
        element.style.marginTop = margin;
        return element;
    }

    public static T MarginTopPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MarginTop(UiUtils.GetLengthPercentage(percentage));
    }

    public static T MarginBottom<T>(this T element, StyleLength margin)
        where T : VisualElement
    {
        element.style.marginBottom = margin;
        return element;
    }

    public static T MarginBottomPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MarginBottom(UiUtils.GetLengthPercentage(percentage));
    }

    public static T MarginLeft<T>(this T element, StyleLength margin)
        where T : VisualElement
    {
        element.style.marginLeft = margin;
        return element;
    }

    public static T MarginLeftPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MarginLeft(UiUtils.GetLengthPercentage(percentage));
    }

    public static T MarginRight<T>(this T element, StyleLength margin)
        where T : VisualElement
    {
        element.style.marginRight = margin;
        return element;
    }

    public static T MarginRightPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.MarginRight(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Padding<T>(this T element, StyleLength all)
        where T : VisualElement
    {
        element.style.paddingTop = all;
        element.style.paddingBottom = all;
        element.style.paddingLeft = all;
        element.style.paddingRight = all;
        return element;
    }

    public static T PaddingPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.Padding(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Padding<T>(this T element, StyleLength vertical, StyleLength horizontal)
        where T : VisualElement
    {
        element.style.paddingTop = vertical;
        element.style.paddingBottom = vertical;
        element.style.paddingLeft = horizontal;
        element.style.paddingRight = horizontal;
        return element;
    }

    public static T PaddingPercent<T>(
        this T element,
        float verticalPercentage,
        float horizontalPercentage
    )
        where T : VisualElement
    {
        return element.Padding(
            UiUtils.GetLengthPercentage(verticalPercentage),
            UiUtils.GetLengthPercentage(horizontalPercentage)
        );
    }

    public static T PaddingTop<T>(this T element, StyleLength padding)
        where T : VisualElement
    {
        element.style.paddingTop = padding;
        return element;
    }

    public static T PaddingTopPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.PaddingTop(UiUtils.GetLengthPercentage(percentage));
    }

    public static T PaddingBottom<T>(this T element, StyleLength padding)
        where T : VisualElement
    {
        element.style.paddingBottom = padding;
        return element;
    }

    public static T PaddingBottomPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.PaddingBottom(UiUtils.GetLengthPercentage(percentage));
    }

    public static T PaddingLeft<T>(this T element, StyleLength padding)
        where T : VisualElement
    {
        element.style.paddingLeft = padding;
        return element;
    }

    public static T PaddingLeftPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.PaddingLeft(UiUtils.GetLengthPercentage(percentage));
    }

    public static T PaddingRight<T>(this T element, StyleLength padding)
        where T : VisualElement
    {
        element.style.paddingRight = padding;
        return element;
    }

    public static T PaddingRightPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.PaddingRight(UiUtils.GetLengthPercentage(percentage));
    }

    public static T Display<T>(this T element, DisplayStyle display)
        where T : VisualElement
    {
        element.style.display = display;
        return element;
    }

    public static T FlexDirection<T>(this T element, FlexDirection direction)
        where T : VisualElement
    {
        element.style.flexDirection = direction;
        return element;
    }

    public static T FlexRow<T>(this T element)
        where T : VisualElement
    {
        element.style.display = DisplayStyle.Flex;
        element.style.flexDirection = UnityEngine.UIElements.FlexDirection.Row;
        return element;
    }

    public static T FlexColumn<T>(this T element)
        where T : VisualElement
    {
        element.style.display = DisplayStyle.Flex;
        element.style.flexDirection = UnityEngine.UIElements.FlexDirection.Column;
        return element;
    }

    public static T JustifyContent<T>(this T element, Justify justify)
        where T : VisualElement
    {
        element.style.justifyContent = justify;
        return element;
    }

    public static T AlignItems<T>(this T element, Align align)
        where T : VisualElement
    {
        element.style.alignItems = align;
        return element;
    }

    public static T AlignSelf<T>(this T element, Align align)
        where T : VisualElement
    {
        element.style.alignSelf = align;
        return element;
    }

    public static T FlexGrow<T>(this T element, float grow)
        where T : VisualElement
    {
        element.style.flexGrow = grow;
        return element;
    }

    public static T FlexShrink<T>(this T element, float shrink)
        where T : VisualElement
    {
        element.style.flexShrink = shrink;
        return element;
    }

    public static T FlexWrap<T>(this T element, Wrap wrap)
        where T : VisualElement
    {
        element.style.flexWrap = wrap;
        return element;
    }

    public static T BackgroundColor<T>(this T element, Color color)
        where T : VisualElement
    {
        element.style.backgroundColor = color;
        return element;
    }

    public static T BackgroundImage<T>(this T element, StyleBackground background)
        where T : VisualElement
    {
        element.style.backgroundImage = background;
        return element;
    }

    public static T BackgroundSize<T>(this T element, BackgroundSizeType type)
        where T : VisualElement
    {
        element.style.backgroundSize = new BackgroundSize(type);
        return element;
    }

    public static T BackgroundPositionX<T>(this T element, BackgroundPositionKeyword keyword)
        where T : VisualElement
    {
        element.style.backgroundPositionX = new BackgroundPosition(keyword);
        return element;
    }

    public static T BackgroundPositionY<T>(this T element, BackgroundPositionKeyword keyword)
        where T : VisualElement
    {
        element.style.backgroundPositionY = new BackgroundPosition(keyword);
        return element;
    }

    public static T TextColor<T>(this T element, Color color)
        where T : VisualElement
    {
        element.style.color = color;
        return element;
    }

    public static T Opacity<T>(this T element, float opacity)
        where T : VisualElement
    {
        element.style.opacity = opacity;
        return element;
    }

    public static T Scale<T>(this T element, Vector2 scale)
        where T : VisualElement
    {
        element.style.scale = scale;
        return element;
    }

    public static T Translate<T>(this T element, Length x, Length y)
        where T : VisualElement
    {
        element.style.translate = new Translate(x, y);
        return element;
    }

    public static T TranslatePercent<T>(this T element, float xPercentage, float yPercentage)
        where T : VisualElement
    {
        return element.Translate(
            UiUtils.GetLengthPercentage(xPercentage),
            UiUtils.GetLengthPercentage(yPercentage)
        );
    }

    public static T FontSize<T>(this T element, float size)
        where T : VisualElement
    {
        element.style.fontSize = size;
        return element;
    }

    public static T TextAlign<T>(this T element, TextAnchor anchor)
        where T : VisualElement
    {
        element.style.unityTextAlign = anchor;
        return element;
    }

    public static T WhiteSpace<T>(this T element, WhiteSpace whiteSpace)
        where T : VisualElement
    {
        element.style.whiteSpace = whiteSpace;
        return element;
    }

    public static T Font<T>(this T element, string fontName)
        where T : VisualElement
    {
        element.style.unityFont = Resources.Load<Font>($"Fonts/{fontName}");
        element.style.unityFontDefinition = new StyleFontDefinition(
            Resources.Load<FontAsset>($"Fonts/{fontName}")
        );
        return element;
    }

    public static T Overflow<T>(this T element, Overflow overflow)
        where T : VisualElement
    {
        element.style.overflow = overflow;
        return element;
    }

    public static T FontStyle<T>(this T element, FontStyle fontStyle)
        where T : VisualElement
    {
        element.style.unityFontStyleAndWeight = fontStyle;
        return element;
    }

    public static T TextOutline<T>(this T element, Color color, float width)
        where T : VisualElement
    {
        element.style.unityTextOutlineColor = color;
        element.style.unityTextOutlineWidth = width;
        return element;
    }

    public static T UserData<T>(this T element, object userData)
        where T : VisualElement
    {
        element.userData = userData;
        return element;
    }

    public static T PickingMode<T>(this T element, PickingMode pickingMode)
        where T : VisualElement
    {
        element.pickingMode = pickingMode;
        return element;
    }

    public static Image ScaleMode(this Image image, ScaleMode scaleMode)
    {
        image.scaleMode = scaleMode;
        return image;
    }

    public static Label RichText(this Label label, bool enabled)
    {
        label.enableRichText = enabled;
        return label;
    }

    public static T BorderWidth<T>(this T element, float width)
        where T : VisualElement
    {
        element.style.borderTopWidth = width;
        element.style.borderBottomWidth = width;
        element.style.borderLeftWidth = width;
        element.style.borderRightWidth = width;
        return element;
    }

    public static T BorderRadius<T>(this T element, StyleLength radius)
        where T : VisualElement
    {
        element.style.borderTopLeftRadius = radius;
        element.style.borderTopRightRadius = radius;
        element.style.borderBottomLeftRadius = radius;
        element.style.borderBottomRightRadius = radius;
        return element;
    }

    public static T BorderRadiusPercent<T>(this T element, float percentage)
        where T : VisualElement
    {
        return element.BorderRadius(UiUtils.GetLengthPercentage(percentage));
    }

    public static T ToggleBorder<T>(this T element, bool on, Color? color = null)
        where T : VisualElement
    {
        Color finalColor =
            !on ? Color.clear
            : color == null ? Color.black
            : (Color)color;

        element.style.borderTopColor = finalColor;
        element.style.borderBottomColor = finalColor;
        element.style.borderLeftColor = finalColor;
        element.style.borderRightColor = finalColor;
        return element;
    }

    public static VisualElement Wrap(this Label label, bool applyAdditionalStyle = true)
    {
        VisualElement wrapper = new VisualElement()
            .WidthPercent(100)
            .Display(DisplayStyle.Flex)
            .AlignItems(Align.Center)
            .FlexDirection(UnityEngine.UIElements.FlexDirection.ColumnReverse)
            .JustifyContent(Justify.Center);
        wrapper.Add(label);

        if (applyAdditionalStyle)
        {
            label
                .MarginLeft(0)
                .MarginRight(0)
                .WhiteSpace(UnityEngine.UIElements.WhiteSpace.Normal)
                .TextAlign(TextAnchor.UpperCenter);
        }

        return wrapper;
    }

    public static Button ApplyCommonMenuButtonStyle(this Button button)
    {
        button
            .BackgroundColor(UiUtils.semiTransparentBlackColor)
            .TextColor(Color.white)
            .BorderRadius(4)
            .PaddingTop(16)
            .PaddingBottom(16)
            .MarginBottom(8)
            .ToggleBorder(false);

        return button;
    }
}
