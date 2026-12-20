pragma Singleton
import QtQuick 2.15

QtObject {
    id: root

    readonly property var themeColors: Theme.currentTheme !== null && Theme.currentTheme !== undefined
        ? Theme.currentTheme.appearance
        : undefined

    readonly property var _fallback: Qt.createQmlObject("import '.'; Light {}", root).appearance

    // 直接代理当前主题 appearance 对象，兼容 Qt 5.15（无需 JS Proxy）并保持属性绑定响应式更新
    readonly property var proxy: themeColors !== undefined ? themeColors : _fallback

    // Sample: Appearance.get("buttonRadius") 或 Appearance.proxy.buttonRadius
    function get(name) {
        return root.proxy ? root.proxy[name] : undefined
    }
}
