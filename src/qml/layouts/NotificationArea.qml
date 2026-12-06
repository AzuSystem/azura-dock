import QtQuick
import QtQuick.Controls
import QtQuick.Window
// import org.kde.layershell 1.0 as LayerShell
    
Window {
    id: windowarea
    visible: true
    width: screen.width / 3
    height: screen.height / 2
    title: "Azura Notification Area"
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
    color: "transparent"
    x: isSpacePresent ? screen.width - width : ( screen.width + window.width ) / 2 - width + 5
    y: isSpacePresent ? screen.height - height : window.y - height - 15
    // x: ( screen.width / 2 ) - ( window.width / 2 )
    // y: autoHidden ? screen.height + 2 : screen.height - window.height - 15

    property bool isSpacePresent: false

    Item {
        id: container
        width: parent.width - 10
        height: parent.height - 10
        anchors.centerIn: parent

        Column {
            anchors.bottom: parent.bottom
            Rectangle {
                width: container.width
                height: 100
                color: "#801E1122"
                border.color: "#20ffffff"
                border.width: 1
                radius: 12
            }
        }
    }
}