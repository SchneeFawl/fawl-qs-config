import QtQuick
import "../"

Item {
    id: rootClock
    // item should be sized perfectly around the text
    implicitWidth: Math.max(timeDisplay.implicitWidth, dateDisplay.implicitWidth)
    implicitHeight: timeDisplay.implicitHeight

    // create variables to hold strings
    property string timeString: "Loading..."
    property string dateString: "Loading..."

    function updateTime() {
            let d = new Date();
            rootClock.timeString = d.toLocaleTimeString(Qt.locale(), "h:mm A");
            rootClock.dateString = Qt.formatDateTime(d, "dddd, dd/MM/yyyy")
        }

    Component.onCompleted: updateTime()

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: rootClock.updateTime()      // rootClock else it gives [unqualified] error
    }

    MouseArea {
        id: clockMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
    }

    BarText {
        id: timeDisplay
        text: rootClock.timeString
        font.bold: true
        anchors.centerIn: parent
        
        opacity: clockMouse.containsMouse ? 0.0 : 1.0

        Behavior on opacity { NumberAnimation { duration: 350 } }
    }

    BarText {
        id: dateDisplay
        text: rootClock.dateString
        font.bold: true
        anchors.centerIn: parent

        opacity: clockMouse.containsMouse ? 1.0 : 0.0

        Behavior on opacity { NumberAnimation { duration: 350 } }
    }
}