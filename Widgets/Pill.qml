import QtQuick
import QtQuick.Effects
import "../Components"

Item {
    id: root
    // anything put in Pill {} will go into innerContainer
    default property alias content: innerContainer.data

    // adjustable properties for tweaking pill (if needed)
    property int paddingX: 24
    property int paddingY: 10

    // pill automatically resizes to fit shit
    implicitWidth: innerContainer.implicitWidth + paddingX
    implicitHeight: innerContainer.implicitHeight + paddingY

    // shadow effect
    MultiEffect {
        source: bgRect
        anchors.fill: bgRect
        shadowEnabled: true
        shadowColor: '#000000'
        shadowOpacity: 0.6
        shadowBlur: 0.18
        shadowVerticalOffset: 1.2
        shadowHorizontalOffset: 0.8
    }

    Rectangle {
        id: bgRect
        color: Theme.pill_bg
        anchors.fill: parent
        radius: 10

        Item {      // the actual widgets get placed here
            id: innerContainer
            anchors.centerIn: parent

            // safely grabs the size of the RowLayout placed inside it
            implicitWidth: children.length === 1 ? children[0].implicitWidth : childrenRect.width
            implicitHeight: children.length === 1 ? children[0].implicitHeight : childrenRect.height
        }
    }
}