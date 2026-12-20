import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import "../../themes"
import "../../components"

ProgressRing {
    property bool running: true  // 兼容BusyIndicator
    state: ProgressRing.Running
    indeterminate: running
}
