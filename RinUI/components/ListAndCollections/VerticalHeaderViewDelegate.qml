import QtQuick 2.15
import QtQuick.Controls 2.15 as QQC2
import "../../themes"
import "../../components"


QQC2.Control {
    id: delegate

    leftPadding: 12
    rightPadding: 12
    topPadding: 7
    bottomPadding: 9

    implicitWidth: Math.max(contentItem.implicitWidth + leftPadding + rightPadding, 32)
    implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding

    background: Item {}

    contentItem: Text {
        id: label
        visible: text.length > 0
        typography: Typography.Body
        color: Theme.currentTheme.colors.textSecondaryColor
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        text: model.display !== undefined ? model.display : (typeof modelData !== "undefined" ? modelData : "")
    }
}
