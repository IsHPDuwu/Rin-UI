pragma Singleton
import QtQuick 2.15

QtObject {
    property var fastInvoke: [0, 0, 0, 1, 1, 1]
    property var strongInvoke: [0.13, 1.62, 0, 0.92, 1, 1]
    property var fastDismiss: [0, 0, 0, 1, 1, 1]
    property var softDismiss: [1, 0, 1, 1, 1, 1]
    property var pointToPoint: [0.55, 0.55, 0, 1, 1, 1]
    property var fadeIn: [0, 0, 1, 1, 1, 1]
    property var fadeOut: [0, 0, 1, 1, 1, 1]
    property var fade: [0, 0, 1, 1, 1, 1]
}
