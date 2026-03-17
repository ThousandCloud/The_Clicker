import QtQuick
import QtQuick.Controls

ApplicationWindow {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("The Clicker")
    color: "white"

    property int totalTime: 5
    property int currentTime: totalTime
    property bool isRunning: false
    property int count: 0

    function formatTime(seconds) {
        var min = Math.floor(seconds / 60)
        var sec = seconds % 60
        return min + ":" + (sec < 10 ? "0" : "") + sec
    }

    Timer {
        id: timer2
        repeat: true
        running: isRunning
        interval: 1000
        onTriggered: if(root.currentTime > 0) {
                         root.currentTime--
                     }else{
                         root.isRunning = false
                         root.count = 0
                         root.color = "#ff0059"
                         root.currentTime = root.totalTime
                         timer.start()
                    }
    }

    Timer {
        id: timer
        interval: 200
        onTriggered: root.color = "white"
    }

    header: MenuBar {
        Menu {
            title: qsTr("&File")
            Action {
                text: qsTr("&Open...")
                onTriggered: console.log("Open action triggered")
            }
            MenuSeparator { }
            Action {
                text: qsTr("&Exit")
                onTriggered: Qt.quit()
            }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 20

        Item {
            width: 200
            height: 200

            // Фоновый круг
            Canvas {
                id: one
                anchors.fill: parent
                onPaint: {
                    var ctx = getContext("2d")
                    ctx.reset()
                    ctx.lineWidth = 10
                    ctx.strokeStyle = "#e0e0e0"
                    ctx.beginPath()
                    ctx.arc(100, 100, 90, 0, 2 * Math.PI)
                    ctx.stroke()
                }
            }

            Canvas {
                id: two
                anchors.fill: parent
                property real progress: currentTime / totalTime
                onProgressChanged: requestPaint()

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.reset()
                    ctx.lineWidth = 10
                    ctx.strokeStyle = "#4CAF50"
                    ctx.lineCap = "round"
                    ctx.beginPath()
                    ctx.arc(100, 100, 90, -0.5 * Math.PI,
                           (-0.5 + 2 * progress) * Math.PI)
                    ctx.stroke()
                }
            }
            Column {
                anchors.centerIn: parent
                Text {
                    id: extTimer
                    text: formatTime(currentTime)
                    font.pixelSize: 32
                    font.bold: true
                }

                Text {
                    id: idText
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: root.count
                    font.pixelSize: 25
                }
            }
        }
    }

    TapHandler {
        onTapped: {
            root.count++
            root.isRunning = true

            if (root.count % 10 === 0) {
                root.color = "#00ffa6"
                root.currentTime = root.totalTime
                timer.start()
            }
        }
    }
}
