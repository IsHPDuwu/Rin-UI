pragma Singleton
import QtQuick 2.15

QtObject {
    id: root

    readonly property var themeColors: Theme.currentTheme !== null && Theme.currentTheme !== undefined
        ? Theme.currentTheme.colors
        : undefined

    // 明亮和暗色主题颜色，直接访问
    readonly property var light: Qt.createQmlObject("import '.'; Light {}", root).colors
    readonly property var dark: Qt.createQmlObject("import '.'; Dark {}", root).colors

    // 直接代理当前主题 colors 对象，兼容 Qt 5.15（无需 JS Proxy）并保持属性绑定响应式更新
    readonly property var proxy: themeColors !== undefined ? themeColors : light

    // Sample: Colors.get("controlColor") 或 Colors.proxy.controlColor
    function get(name) {
        return root.proxy ? root.proxy[name] : undefined
    }
}
