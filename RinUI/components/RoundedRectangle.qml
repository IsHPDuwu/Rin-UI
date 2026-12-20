import QtQuick 2.15
import QtQuick.Shapes 1.15

Item {
    id: root

    property color color: "transparent"
    property real radius: 0
    property real topLeftRadius: -1
    property real topRightRadius: -1
    property real bottomLeftRadius: -1
    property real bottomRightRadius: -1

    property alias border: uniformRect.border

    readonly property real _maxR: Math.max(0, Math.min(width, height) / 2)
    readonly property real _tl: Math.min(Math.max(0, topLeftRadius < 0 ? radius : topLeftRadius), _maxR)
    readonly property real _tr: Math.min(Math.max(0, topRightRadius < 0 ? radius : topRightRadius), _maxR)
    readonly property real _br: Math.min(Math.max(0, bottomRightRadius < 0 ? radius : bottomRightRadius), _maxR)
    readonly property real _bl: Math.min(Math.max(0, bottomLeftRadius < 0 ? radius : bottomLeftRadius), _maxR)
    readonly property bool _uniformRadius: (_tl === _tr && _tr === _br && _br === _bl)

    readonly property bool _hasBorder: uniformRect.border.width > 0 && uniformRect.border.color.a > 0
    readonly property real _ins: _hasBorder ? uniformRect.border.width / 2.0 : 0
    readonly property real _x0: _ins
    readonly property real _y0: _ins
    readonly property real _x1: Math.max(_ins, width - _ins)
    readonly property real _y1: Math.max(_ins, height - _ins)
    readonly property real _rTL: _tl > 0 ? Math.max(0, _tl - _ins) : 0
    readonly property real _rTR: _tr > 0 ? Math.max(0, _tr - _ins) : 0
    readonly property real _rBR: _br > 0 ? Math.max(0, _br - _ins) : 0
    readonly property real _rBL: _bl > 0 ? Math.max(0, _bl - _ins) : 0

    Rectangle {
        id: uniformRect
        anchors.fill: parent
        visible: root._uniformRadius
        radius: root._tl
        color: root.color
        border.width: 0
        border.color: "transparent"
        antialiasing: true
    }

    Shape {
        anchors.fill: parent
        visible: !root._uniformRadius && root.width > 0 && root.height > 0
        antialiasing: true
        smooth: true

        ShapePath {
            fillColor: root.color
            strokeColor: root._hasBorder ? uniformRect.border.color : "transparent"
            strokeWidth: root._hasBorder ? uniformRect.border.width : -1
            joinStyle: ShapePath.RoundJoin

            startX: root._x0 + root._rTL
            startY: root._y0

            PathLine { x: root._x1 - root._rTR; y: root._y0 }
            PathArc {
                x: root._x1
                y: root._y0 + root._rTR
                radiusX: root._rTR
                radiusY: root._rTR
                direction: PathArc.Clockwise
            }
            PathLine { x: root._x1; y: root._y1 - root._rBR }
            PathArc {
                x: root._x1 - root._rBR
                y: root._y1
                radiusX: root._rBR
                radiusY: root._rBR
                direction: PathArc.Clockwise
            }
            PathLine { x: root._x0 + root._rBL; y: root._y1 }
            PathArc {
                x: root._x0
                y: root._y1 - root._rBL
                radiusX: root._rBL
                radiusY: root._rBL
                direction: PathArc.Clockwise
            }
            PathLine { x: root._x0; y: root._y0 + root._rTL }
            PathArc {
                x: root._x0 + root._rTL
                y: root._y0
                radiusX: root._rTL
                radiusY: root._rTL
                direction: PathArc.Clockwise
            }
        }
    }
}
