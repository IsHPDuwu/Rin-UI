import QtQuick 2.15 as QQ
import QtQuick 2.15
import "." as Local
import "../../components"
import QtQuick.Controls 2.15
import "../../themes"


QQ.TableView {
    id: root
    clip: true
    activeFocusOnTab: true
    interactive: true

    // Qt 6 TableView enums reproduced for Qt 5.15 compatibility
    enum SelectionBehavior {
        SelectionDisabled = 0,
        SelectCells = 1,
        SelectRows = 2,
        SelectColumns = 3
    }

    enum SelectionMode {
        SingleSelection = 1,
        ContiguousSelection = 4,
        ExtendedSelection = 3
    }

    enum EditTrigger {
        NoEditTriggers = 0,
        SingleTapped = 1,
        DoubleTapped = 2,
        EditKeyPressed = 4,
        AnyKeyPressed = 8
    }

    // 外观属性（保留）
    property bool rowDividers: true
    property bool columnDividers: false

    // 交互状态属性（保留，用于 hover/press 视觉反馈）
    property int hoveredRow: -1
    property int pressedRow: -1

    // Qt 6 兼容的选择与编辑属性
    property int selectionBehavior: Local.TableView.SelectRows
    property int selectionMode: Local.TableView.ExtendedSelection
    property int editTriggers: Local.TableView.DoubleTapped
    property int currentRow: -1
    property int currentColumn: -1
    property int _anchorRow: -1
    property int _anchorColumn: -1
    property int editingRow: -1
    property int editingColumn: -1

    // 兼容 Qt 6 selectionModel API（支持 isSelected / select / clearSelection / selectionChanged）
    property QtObject selectionModel: QtObject {
        id: internalSelectionModel
        property var _selectedMap: ({})
        signal selectionChanged()

        function _key(idx) {
            if (!idx) return ""
            return idx.row + ":" + idx.column
        }

        function isSelected(idx) {
            var k = _key(idx)
            return k !== "" && !!_selectedMap[k]
        }

        function clearSelection() {
            _selectedMap = ({})
            selectionChanged()
        }

        function setSelectedKeys(newMap) {
            _selectedMap = newMap
            selectionChanged()
        }

        function toggleKey(row, col) {
            var copy = Object.assign({}, _selectedMap)
            var k = row + ":" + col
            if (copy[k]) {
                delete copy[k]
            } else {
                copy[k] = true
            }
            _selectedMap = copy
            selectionChanged()
        }
    }

    function index(row, column) {
        return { row: row, column: column }
    }

    function clearSelection() {
        currentRow = -1
        currentColumn = -1
        _anchorRow = -1
        _anchorColumn = -1
        if (selectionModel && selectionModel.clearSelection)
            selectionModel.clearSelection()
    }

    function stopEditing() {
        editingRow = -1
        editingColumn = -1
    }

    function startEditing(row, column) {
        if (!root.enabled || root.editTriggers === Local.TableView.NoEditTriggers)
            return
        editingRow = row
        editingColumn = column
    }

    function selectCell(row, column, modifiers) {
        if (!root.enabled)
            return
        if (modifiers === undefined) modifiers = Qt.NoModifier

        stopEditing()

        if (selectionBehavior === Local.TableView.SelectionDisabled) {
            clearSelection()
            return
        }

        currentRow = row
        currentColumn = column

        var ctrl = (modifiers & Qt.ControlModifier) !== 0
        var shift = (modifiers & Qt.ShiftModifier) !== 0
        var allowMulti = selectionMode === Local.TableView.ExtendedSelection
        var allowRange = selectionMode === Local.TableView.ContiguousSelection || selectionMode === Local.TableView.ExtendedSelection

        var newMap = (ctrl && allowMulti) ? Object.assign({}, selectionModel._selectedMap) : ({})

        function markTarget(r, c, toggle) {
            if (selectionBehavior === Local.TableView.SelectRows) {
                var already = toggle && selectionModel.isSelected(index(r, 0))
                for (var cc = 0; cc < root.columns; cc++) {
                    var rk = r + ":" + cc
                    if (already) delete newMap[rk]
                    else newMap[rk] = true
                }
            } else if (selectionBehavior === Local.TableView.SelectColumns) {
                var alreadyC = toggle && selectionModel.isSelected(index(0, c))
                for (var rr = 0; rr < root.rows; rr++) {
                    var ck = rr + ":" + c
                    if (alreadyC) delete newMap[ck]
                    else newMap[ck] = true
                }
            } else {
                var k = r + ":" + c
                if (toggle && newMap[k]) delete newMap[k]
                else newMap[k] = true
            }
        }

        if (shift && allowRange && _anchorRow >= 0 && _anchorColumn >= 0) {
            var r0 = Math.min(_anchorRow, row)
            var r1 = Math.max(_anchorRow, row)
            var c0 = Math.min(_anchorColumn, column)
            var c1 = Math.max(_anchorColumn, column)
            if (selectionBehavior === Local.TableView.SelectRows) {
                for (var r = r0; r <= r1; r++) markTarget(r, 0, false)
            } else if (selectionBehavior === Local.TableView.SelectColumns) {
                for (var c = c0; c <= c1; c++) markTarget(0, c, false)
            } else {
                for (var rr2 = r0; rr2 <= r1; rr2++) {
                    for (var cc2 = c0; cc2 <= c1; cc2++) {
                        markTarget(rr2, cc2, false)
                    }
                }
            }
        } else {
            _anchorRow = row
            _anchorColumn = column
            markTarget(row, column, ctrl && allowMulti)
        }

        selectionModel.setSelectedKeys(newMap)
    }

    onSelectionBehaviorChanged: {
        if (selectionBehavior === Local.TableView.SelectionDisabled)
            clearSelection()
    }

    Keys.onPressed: function(event) {
        if (!root.enabled) return
        if (editingRow >= 0 && editingColumn >= 0) {
            if (event.key === Qt.Key_Escape) {
                stopEditing()
                event.accepted = true
            }
            return
        }

        var r = currentRow < 0 ? 0 : currentRow
        var c = currentColumn < 0 ? 0 : currentColumn
        if (event.key === Qt.Key_Up) {
            if (root.rows > 0) selectCell(Math.max(0, r - 1), c, event.modifiers)
            event.accepted = true
        } else if (event.key === Qt.Key_Down) {
            if (root.rows > 0) selectCell(Math.min(root.rows - 1, r + 1), c, event.modifiers)
            event.accepted = true
        } else if (event.key === Qt.Key_Left) {
            if (root.columns > 0) selectCell(r, Math.max(0, c - 1), event.modifiers)
            event.accepted = true
        } else if (event.key === Qt.Key_Right) {
            if (root.columns > 0) selectCell(r, Math.min(root.columns - 1, c + 1), event.modifiers)
            event.accepted = true
        } else if ((event.key === Qt.Key_F2 || event.key === Qt.Key_Return || event.key === Qt.Key_Enter)
                   && (root.editTriggers & Local.TableView.EditKeyPressed)) {
            if (currentRow >= 0 && currentColumn >= 0) {
                startEditing(currentRow, currentColumn)
                event.accepted = true
            }
        } else if (event.text && event.text.length > 0
                   && (root.editTriggers & Local.TableView.AnyKeyPressed)) {
            if (currentRow >= 0 && currentColumn >= 0) {
                startEditing(currentRow, currentColumn)
                event.accepted = true
            }
        }
    }

    columnSpacing: 4
    rowSpacing: 4

    // 滚动条 / ScrollBar //
    ScrollBar.vertical: ScrollBar {
        policy: ScrollBar.AsNeeded
    }
    ScrollBar.horizontal: ScrollBar {
        policy: ScrollBar.AsNeeded
    }

    // Helper: compute column divider x position in content coordinates
    function getDividerX(dividerIndex) {
        if (!root.columnWidthProvider) return 0
        var x = 0
        for (var i = 0; i <= dividerIndex; i++) {
            x += root.columnWidthProvider(i)
        }
        x += (dividerIndex + 1) * root.columnSpacing
        return x
    }

    // Column dividers drawn at table level (continuous vertical lines)
    Repeater {
        model: root.columnDividers && root.columns > 1 ? root.columns - 1 : 0

        Rectangle {
            x: root.getDividerX(index) - root.contentX
            y: 0
            width: 1
            height: root.height
            color: Theme.currentTheme.colors.dividerBorderColor
        }
    }

    delegate: TableViewDelegate {
        tableView: root
        text: model.display !== undefined && model.display !== null ? String(model.display) : ""
        rowDividers: root.rowDividers
    }

    // 更新动画
    property Animation updateAnimation: ParallelAnimation {
        NumberAnimation {
            target: root
            property: "contentY"
            from: -12
            to: 0
            duration: Utils.animationSpeedMiddle
            easing.type: Easing.OutQuint
        }

        NumberAnimation {
            target: root
            property: "opacity"
            from: 0
            to: 1
            duration: Utils.animationSpeed
            easing.type: Easing.OutQuart
        }
    }

    onModelChanged: {
        clearSelection()
        updateAnimation.restart()
        _connectModelSignals()
    }

    function _connectModelSignals() {
        if (!model) return
        if (model.rowsInserted !== undefined) model.rowsInserted.connect(updateAnimation.restart)
        if (model.rowsRemoved !== undefined) model.rowsRemoved.connect(updateAnimation.restart)
        if (model.rowsMoved !== undefined) model.rowsMoved.connect(updateAnimation.restart)
        if (model.modelReset !== undefined) model.modelReset.connect(updateAnimation.restart)
    }
}
