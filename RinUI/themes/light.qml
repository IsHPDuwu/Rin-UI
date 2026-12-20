
import QtQuick 2.15

QtObject {
    property string name: "Light"
    property bool isDark: false

    // Colors //
    property QtObject colors: QtObject {
        // Controls
        property color controlColor: Utils.alpha("#ffffff", 0.7)
        property color controlSecondaryColor: Utils.alpha("#F9F9F9", 0.5)
        property color controlTertiaryColor: Utils.alpha("#F9F9F9", 0.3)
        property color controlQuaternaryColor: Utils.alpha("#F3F3F3", 0.76)
        property color controlStrongColor: Utils.alpha("#000000", 0.4458)
        property color controlInputActiveColor: "#ffffff"

        property color controlAltSecondaryColor: Utils.alpha("#000000", 0.0241)
        property color controlAltTertiaryColor: Utils.alpha("#000000", 0.0578)
        property color controlAltQuaternaryColor: Utils.alpha("#000000", 0.0924)

        property color controlFillColor: Utils.alpha("#ffffff", 0.7)
        property color controlFillSecondaryColor: Utils.alpha("#F9F9F9", 0.5)
        property color controlFillTertiaryColor: Utils.alpha("#F9F9F9", 0.3)
        property color controlFillQuaternaryColor: Utils.alpha("#F3F3F3", 0.76)

        property color controlBorderColor: Utils.alpha("#000000", 0.06)
        property color controlBottomBorderColor: Utils.alpha("#000000", 0.16)
        property color controlBorderStrongColor: Utils.alpha("#000000", 0.6063)
        property color controlBorderAccentColor: Utils.alpha("#ffffff", 0.08)
        property color controlBorderAccentSecondaryColor: Utils.alpha("#000000", 0.4)
        property color controlBorderAccentTertiaryColor: Utils.alpha("#000000", 0.2169)
        property color controlBorderAccentDisabledColor: Utils.alpha("#000000", 0.0578)
        property color textControlBorderColor: Utils.alpha("#000000", 0.45)
        property color textControlBorderFocusedColor: Utils.primaryColor
        property color flyoutBorderColor: Utils.alpha("#000000", 0.0578)

        property color controlSolidColor: "#ffffff"
        property color dividerBorderColor: Utils.alpha("#000000", 0.0803)
        // Accessibility
        property color focusBorderOuter: Utils.alpha("#000000", 0.8956)
        property color focusBorderInner: "#ffffff"

        // Card
        property color cardColor: Utils.alpha("#ffffff", 0.7)
        property color cardSecondaryColor: Utils.alpha("#F6F6F6", 0.5)
        property color cardTertiaryColor: Utils.alpha("#ffffff", 1)
        property color cardBorderColor: Utils.alpha("#000000", 0.0578)

        // Background
        property color backgroundColor: "#F3F3F3"
        property color windowBorderColor: Utils.alpha("#757575", 0.0924)
        property color backgroundAcrylicColor: "#F9F9F9"
        property color backgroundSmokeColor: Utils.alpha("#000000", 0.3)

        property color subtleColor: Utils.alpha("#ffffff", 0)
        property color subtleSecondaryColor: Utils.alpha("#000000", 0.0373)
        property color subtleTertiaryColor: Utils.alpha("#000000", 0.0241)
        property color captionCloseColor: "#c42b1c"
        property color captionCloseTextColor: "#ffffff"

        // Layer
        property color layerColor: Utils.alpha("#ffffff", 0.5)

        // Text
        property color textColor: "#1b1b1b"
        property color textSecondaryColor: Utils.alpha("#000000", 0.6063)
        property color textTertialyColor: Utils.alpha("#000000", 0.4458)
        property color textDisabledColor: Utils.alpha("#000000", 0.3614)
        property color textAccentColor: primaryColor
        property color textOnAccentColor: "#ffffff"
        property color textSelectedColor: "#ffffff"

        property color primaryColor: Utils.primaryColor
        property color disabledColor: "#000000"

        // System Colors
        property color systemAttentionColor: primaryColor
        property color systemSuccessColor: "#0f7b0f"
        property color systemCautionColor: "#9d5d00"
        property color systemCriticalColor: "#c42b1c"
        property color systemNeutralColor: "#8d8d8d"

        property color systemAttentionBackgroundColor: "#fbfbfb"
        property color systemSuccessBackgroundColor: "#dff6dd"
        property color systemCautionBackgroundColor: "#fff4ce"
        property color systemCriticalBackgroundColor: "#fde7e9"
        property color systemNeutralBackgroundColor: "#f9f9f9"
    }

    // Appearance //
    property QtObject appearance: QtObject {
        property int buttonRadius: 5
        property int borderWidth: 1
        property real borderFactor: 0.9
        property real borderOnAccentFactor: 1.08
        property int smallRadius: 3

        property int dialogTitleBarHeight: 32
        property int windowTitleBarHeight: 48
        property int windowRadius: 7
        property int windowButtonWidth: 46

        property int scrollBarMinWidth: 2
        property int scrollBarWidth: 6
        property int scrollBarPadding: 3

        property int sliderHandleSize: 20
    }

    // Shadows //
    property var shadows: {
        "dialog": {
            "color": Utils.alpha("#000000", 0.19),  // 模糊颜色
            "blur": 64,  // 模糊度
            "offsetY": 32
        },
        "tooltip": {
            "color": Utils.alpha("#000000", 0.14),
            "blur": 8,
            "offsetY": 4
        },
        "cardRest": {
            "color": Utils.alpha("#000000", 0.04),
            "blur": 4,
            "offsetY": 2
        },
        "flyout": {
            "color": Utils.alpha("#000000", 0.14),
            "blur": 24,
            "offsetY": 8
        },
    }

    // Typography //
    property QtObject typography: QtObject {
        // property string fontFamily: "Segoe UI"
        // property string fontIcon: "FluentSystemIcons-Resizeable.ttf"  // 字体图标路径 / font icon (put it in the "assets/fonts" folder)
        // Font Sizes
        property int displaySize: 68
        property int titleLargeSize: 40
        property int titleSize: 28
        property int subtitleSize: 20
        property int bodyLargeSize: 18
        property int bodySize: 14
        property int bodyStrongSize: 14
        property int captionSize: 12
        // Line Heights
        property int displayLineHeight: 92
        property int titleLargeLineHeight: 52
        property int titleLineHeight: 36
        property int subtitleLineHeight: 28
        property int bodyLargeLineHeight: 24
        property int bodyLineHeight: 20
        property int bodyStrongLineHeight: 20
        property int captionLineHeight: 16
    }
}
