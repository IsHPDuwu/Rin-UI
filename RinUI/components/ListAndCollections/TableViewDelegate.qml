import QtQuick 2.15
import QtQuick.Controls 2.15 as QQC2
import "." as Local
import "../../themes"
import "../../components"


QQC2.Control {
    id: delegate
    implicitWidth: Math.max(80, contentItem.implicitWidth)
    implicitHeight: contentItem.implicitHeight

    property var tableView: null
    property string text: ""
    property bool rowDividers: true

    property int contentLeftPadding: 12
    property int contentRightPadding: 12
    property int contentTopPadding: 7
    property int contentBottomPadding: 9

    readonly property bool _hasRowCol: typeof row !== "undefined" && typeof column !== "undefined"
    readonly property int _row: _hasRowCol ? row : -1
    readonly property int _col: _hasRowCol ? column : -1
    readonly property bool editing: tableView !== null
        && _row >= 0 && _col >= 0
        && tableView.editingRow === _row
        && tableView.editingColumn === _col
        && typeof _displayValue !== "boolean"
    readonly property var _displayValue: (typeof model !== "undefined" && model && model.display !== undefined)
        ? model.display
        : delegate.text

    // 行选中状态（isSelected查询selectionModel支持多选）
    property int selectionRevision: 0

    readonly property bool current: tableView !== null
        && _row >= 0 && _col >= 0
        && tableView.currentRow === _row
        && tableView.currentColumn === _col

    readonly property bool selected: {
        selectionRevision
        var tv = delegate.tableView
        if (!tv || !tv.selectionModel || _row < 0 || _col < 0)
            return false
        return tv.selectionModel.isSelected(tv.index(_row, _col))
    }

    property bool highlighted: {
        selectionRevision

        var tv = delegate.tableView
        if (!tv || _row < 0)
            return false

        if (tv.selectionBehavior === Local.TableView.SelectionDisabled)
            return false

        if (tv.selectionBehavior === Local.TableView.SelectCells)
            return delegate.selected

        if (tv.currentRow === _row)
            return true

        if (!tv.selectionModel)
            return false

        for (var c = 0; c < tv.columns; c++) {
            if (tv.selectionModel.isSelected(tv.index(_row, c)))
                return true
        }

        return false
    }

    Connections {
        target: delegate.tableView ? delegate.tableView.selectionModel : null

        function onSelectionChanged() {
            delegate.selectionRevision++
        }
    }

    leftPadding: 0
    rightPadding: 0
    topPadding: 0
    bottomPadding: 0

    // accessibility (SingleSelection)
    FocusIndicator {
        control: parent
    }

    MouseArea {
        anchors.fill: parent
        enabled: delegate.enabled && (!delegate.tableView || delegate.tableView.enabled) && typeof delegate._displayValue !== "boolean" && !delegate.editing
        hoverEnabled: true
        z: 1
        onEntered: {
            if (delegate.tableView) delegate.tableView.hoveredRow = delegate._row
        }
        onExited: {
            if (delegate.tableView && delegate.tableView.hoveredRow === delegate._row)
                delegate.tableView.hoveredRow = -1
        }
        onClicked: function(mouse) {
            if (!delegate.tableView || delegate._row < 0 || delegate._col < 0) return
            delegate.tableView.forceActiveFocus()
            delegate.tableView.selectCell(delegate._row, delegate._col, mouse.modifiers)
            if (delegate.tableView.editTriggers & Local.TableView.SingleTapped) {
                delegate.tableView.startEditing(delegate._row, delegate._col)
            }
        }
        onDoubleClicked: function(mouse) {
            if (!delegate.tableView || delegate._row < 0 || delegate._col < 0) return
            delegate.tableView.forceActiveFocus()
            delegate.tableView.selectCell(delegate._row, delegate._col, mouse.modifiers)
            if (delegate.tableView.editTriggers & Local.TableView.DoubleTapped) {
                delegate.tableView.startEditing(delegate._row, delegate._col)
            }
        }
    }

    contentItem: Item {
        implicitWidth: {
            if (typeof delegate._displayValue === "boolean")
                return (boolDisplay.item ? boolDisplay.item.implicitWidth : 20) + delegate.contentLeftPadding + delegate.contentRightPadding
            return label.implicitWidth + delegate.contentLeftPadding + delegate.contentRightPadding
        }
        implicitHeight: {
            if (typeof delegate._displayValue === "boolean")
                return 20 + delegate.contentTopPadding + delegate.contentBottomPadding
            return label.implicitHeight + delegate.contentTopPadding + delegate.contentBottomPadding
        }

        Text {
            id: label
            anchors.fill: parent
            anchors.leftMargin: delegate.contentLeftPadding
            anchors.rightMargin: delegate.contentRightPadding
            anchors.topMargin: delegate.contentTopPadding
            anchors.bottomMargin: delegate.contentBottomPadding
            visible: typeof delegate._displayValue !== "boolean" && !delegate.editing && text.length > 0
            typography: Typography.Body
            color: delegate.enabled ? Theme.currentTheme.colors.textColor : Theme.currentTheme.colors.textDisabledColor
            verticalAlignment: Text.AlignVCenter
            wrapMode: Text.NoWrap
            elide: Text.ElideRight
            text: typeof delegate._displayValue !== "boolean" && delegate._displayValue !== undefined && delegate._displayValue !== null
                ? String(delegate._displayValue) : ""
        }

        Loader {
            id: boolDisplay
            anchors.verticalCenter: parent.verticalCenter
            x: delegate.contentLeftPadding
            z: 2
            active: typeof delegate._displayValue === "boolean"
            sourceComponent: Component {
                CheckBox {
                    focusPolicy: Qt.TabFocus
                    checked: typeof delegate._displayValue === "boolean" ? delegate._displayValue : false
                    enabled: delegate.tableView
                        ? (delegate.tableView.enabled && delegate.tableView.editTriggers !== Local.TableView.NoEditTriggers)
                        : false
                    implicitHeight: 20
                    onToggled: {
                        if (typeof model !== "undefined" && model) {
                            model.display = checked
                        }
                    }
                }
            }
        }

        Loader {
            id: editorLoader
            anchors.fill: parent
            z: 3
            active: delegate.editing
            sourceComponent: textEditor
        }
    }

    background: Item {
        visible: delegate.tableView && delegate.tableView.selectionBehavior === Local.TableView.SelectCells
            ? true
            : delegate._col === 0
        anchors.fill: parent

        // 背景宽度：单元格选择模式下覆盖单元格，行选择模式下至少覆盖视口
        property real bgWidth: {
            var tv = delegate.tableView
            if (!tv) return delegate.width
            if (tv.selectionBehavior === Local.TableView.SelectCells) return delegate.width
            return Math.max(tv.width, tv.contentWidth)
        }

        Rectangle {
            id: backgroundRect
            width: parent.bgWidth
            height: parent.height
            radius: 3
            visible: delegate.highlighted || (delegate.rowDividers && delegate._row >= 0 && delegate._row % 2 === 0)
            color: Theme.currentTheme.colors.subtleTertiaryColor

            Indicator {
                currentItemHeight: parent.height
                visible: delegate.highlighted
            }

            Behavior on color { ColorAnimation { duration: Utils.appearanceSpeed; easing.type: Easing.InOutQuart } }
        }

        Rectangle {
            id: actionBackground
            width: parent.bgWidth
            height: parent.height
            radius: 3
            color: Theme.currentTheme.colors.subtleSecondaryColor
            opacity: delegate.highlighted ? 1 : 0

            Behavior on color { ColorAnimation { duration: Utils.appearanceSpeed; easing.type: Easing.InOutQuart } }
            Behavior on opacity { NumberAnimation { duration: Utils.appearanceSpeed; easing.type: Easing.InOutQuart } }
        }
    }

    Component {
        id: textEditor

        TextField {
            id: editField
            anchors.fill: parent
            text: delegate._displayValue !== undefined && delegate._displayValue !== null ? String(delegate._displayValue) : ""
            focus: true

            function commit() {
                if (typeof model !== "undefined" && model) {
                    model.display = editField.text
                }
                if (delegate.tableView) {
                    delegate.tableView.stopEditing()
                }
            }

            Component.onCompleted: {
                selectAll()
                forceActiveFocus()
            }

            onAccepted: commit()
            onEditingFinished: commit()
            Keys.onEscapePressed: {
                if (delegate.tableView)
                    delegate.tableView.stopEditing()
            }
        }
    }
}
