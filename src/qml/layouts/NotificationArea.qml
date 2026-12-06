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
    x: screen.width - width
    y: isSpacePresent ? screen.height - height : window.y - height - 15
    // x: ( screen.width / 2 ) - ( window.width / 2 )
    // y: autoHidden ? screen.height + 2 : screen.height - window.height - 15

    property bool isSpacePresent: false
}