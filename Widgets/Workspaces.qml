import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import Quickshell.Hyprland
import "../Components"

Item {
    id: workspaceRoot
    implicitWidth: pillBg.implicitWidth
    implicitHeight: pillBg.implicitHeight

    // shadow effect
    MultiEffect {
        source: pillBg
        anchors.fill: pillBg
        shadowEnabled: true
        shadowColor: '#000000'
        shadowOpacity: 0.6
        shadowBlur: 0.18
        shadowVerticalOffset: 1.2
        shadowHorizontalOffset: 0.8
    }

    // box/pill
    Rectangle {
        id: pillBg
        color: Theme.pill_bg
        radius: 10
        implicitWidth: dotLayout.implicitWidth + 24
        implicitHeight: 25

        // workspaces
        RowLayout {
            id: dotLayout
            anchors.centerIn: pillBg
            spacing: 10
            
            Repeater {
                // data feed (id of worksapces)
                model: Hyprland.workspaces
                
                Rectangle {     // the delegate
                    required property var modelData
                    width: 10
                    height: 10
                    radius: 5

                    // color: modelData.id === Hyprland.focusedWorkspace?.id ? Theme.bar_c3 : Theme.dot_inactive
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
}
