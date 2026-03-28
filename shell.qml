import QtQuick
import Quickshell
import QtQuick.Layouts
import "Widgets"
import "Components"

PanelWindow { // qmllint disable uncreatable-type
    id: topBar

    // tell Wayland to attach it
    anchors {
        top: true
        left: true
        right: true
    }

    margins {        // qmllint disable
        left: 18        // qmllint disable
        right: 18        // qmllint disable
        top: 6        // qmllint disable
    }

    implicitHeight: 33
    exclusiveZone: 36
    color: "transparent"

    // background
    Rectangle {
        anchors.fill: parent
        color: '#1c1c2c'
        radius: 12
        
        // main container
        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            spacing: 0      // control spacing inside zones?

            // Left zone
            RowLayout {
                Layout.alignment: Qt.AlignLeft
                spacing: 10

                BarText {
                    text: "󰫢 AI"
                    color: Theme.bar_c2
                    font.bold: true
                }
                BarText {
                    text: "󰍛 4GB"
                    color: Theme.bar_c1
                }
                BarText {
                    text: "󰓅 67%"
                    color: Theme.bar_c1
                }
                BarText {
                    text: " 45°C"
                    color: Theme.bar_c1
                }
            }

            Item { Layout.fillWidth: true }

            // Center zone
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: 16

                Workspaces {}

                Clock {}

                // media controls (center right)
                RowLayout {
                    spacing: 10
                    BarText { text: "󰎆 Song Name"; color: Theme.bar_c4 }
                    BarText { text: "⏯" }
                    BarText { text: " 50%" }
                    BarText { text: " " }
                    BarText { text: " " }
                }
            }

            Item { Layout.fillWidth: true }

            // Right zone
            RowLayout {
                Layout.alignment: Qt.AlignRight
                spacing: 15

                BarText { text: "^ Tray" }
                BarText { text: "󰆏"; color: Theme.bar_c5 } // clipboard icon
                BarText { text: "󰸉"; color: Theme.bar_c6  } // theme/wallpaper icon
                BarText {      // power icon
                    text: "⏻"
                    color: Theme.bar_c7
                    font.pixelSize: 13
                }
            }
        }
    }
}
