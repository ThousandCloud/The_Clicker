import QtQuick
import QtQuick.Controls

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("The Clicker")

    Column {

        id: maincolumn
        anchors.centerIn: parent
        anchors.margins: 20

        Text {
            id: idText
            property int count: 0
            text: count
            font.pixelSize: 25
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Button {
            id: idButtton
            text: "+"
            anchors.horizontalCenter: parent.horizontalCenter
            width: 300
            height: 50
            onClicked: idText.count++
        }
    }
}
