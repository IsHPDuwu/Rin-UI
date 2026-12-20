import QtQuick 2.15
import QtGraphicalEffects 1.15

Item {
    id: root

    property real radius: 0
    property real blur: 10
    property real spread: 0
    property color color: Qt.rgba(0, 0, 0, 0.2)
    property vector2d offset: Qt.vector2d(0, 0)
    property bool cached: true

    readonly property real _effectiveRadius: Math.min(Math.max(0, blur / 2.0), 64)
    readonly property real _pad: Math.ceil(_effectiveRadius + Math.max(Math.abs(offset.x), Math.abs(offset.y)) + Math.max(0, spread) + 2)

    Item {
        id: sourceWrapper
        x: -root._pad
        y: -root._pad
        width: root.width + root._pad * 2
        height: root.height + root._pad * 2
        visible: false

        Rectangle {
            x: root._pad - root.spread
            y: root._pad - root.spread
            width: Math.max(0, root.width + root.spread * 2)
            height: Math.max(0, root.height + root.spread * 2)
            radius: Math.max(0, root.radius + root.spread)
            color: root.color
            antialiasing: true
        }
    }

    DropShadow {
        x: -root._pad
        y: -root._pad
        width: sourceWrapper.width
        height: sourceWrapper.height
        visible: root.visible && root.width > 0 && root.height > 0
        source: visible ? sourceWrapper : null
        horizontalOffset: root.offset.x
        verticalOffset: root.offset.y
        radius: root._effectiveRadius
        samples: Math.min(Math.max(1, Math.round(1 + radius * 2)), 33)
        color: root.color
        transparentBorder: true
        cached: root.cached
        fast: true
    }
}
