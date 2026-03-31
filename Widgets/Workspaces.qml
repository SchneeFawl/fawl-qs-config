import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import "../Components"

Pill {
    paddingX: 24
    paddingY: 18

    // workspaces
    RowLayout {
        spacing: 10
        
        Repeater {
            model: Hyprland.workspaces      // data feed (id of worksapces)
            
            Rectangle {     // the delegate
                required property var modelData
                width: 6
                height: 6
                radius: 3

                /* color: modelData.id === Hyprland.focusedWorkspace?.id ? Theme.bar_c3 : Theme.dot_inactive */
                color: modelData.active ? Theme.bar_c3 : Theme.dot_inactive

                Behavior on color { ColorAnimation { duration: 150 } }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    hoverEnabled: true

                    onClicked: modelData.activate()
                }
            }
        }
    }
}
