import QtQuick
import QtQuick.Controls
import QtQuick.Window
import org.kde.layershell 1.0 as LayerShell
import "Dock"

Window {
    id: window
    visible: true
    width: isDockFloating ? screen.width * ( dockWidth / 100 ) : screen.width
    height: 50
    title: "Azura Dock"
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
    color: "transparent"
    x: ( screen.width / 2 ) - ( window.width / 2 )
    y: autoHidden ? screen.height + 2 : screen.height - window.height - 15

    LayerShell.Window.anchors: LayerShell.Window.AnchorBottom
    LayerShell.Window.layer: LayerShell.Window.LayerTop
    LayerShell.Window.margins.bottom: autoHidden ? -window.height + 2 : 15
    
    LayerShell.Window.exclusionZone: allowAutoHide ? -1 : window.height + LayerShell.Window.margins.bottom
    // LayerShell.Window.keyboardInteractivity: LayerShell.Window.KeyboardInteractivityNone

    property int dockWidth: 80
    property bool isDockFloating: true // wip

    property date currentTime: new Date()
    property date currentDate: new Date()
    property bool allowAutoHide: true
    property bool autoHidden: false // the visibility of the dock itself

    property bool isModalOpen: {
        if ( startMenu.active || wifiMenu.visible ) {
            return true
        } else {
            return false
        }
    }

    WifiMenu {
        id: wifiMenu
        visible: false
    }
    
    OnScreenDisplay {}

    Behavior on y {
        NumberAnimation {
            duration: 650
            easing.type: Easing.InOutQuart
        }
    }

    // nahh bruh ts will segfault it :sob: someone pls help, make a pr!
    // Behavior on LayerShell.Window.margins.bottom {
    //     NumberAnimation {
    //         duration: 650
    //         easing.type: Easing.InOutQuart
    //     }
    // }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: currentTime = new Date()
    }

    Timer {
        id: autoHide
        interval: 1500
        running: allowAutoHide
        repeat: false

        onTriggered: { if ( !autoHideMouseArea.containsMouse && !isModalOpen ) { autoHidden = true } }
    }

    DockHorizontal { id: dock }

    HoverHandler {
        // width: parent.width
        // height: parent.height
        // acceptedButtons: Qt.NoButton
        id: autoHideMouseArea
        enabled: allowAutoHide
        blocking: false

        onHoveredChanged: {
            if ( hovered ) { autoHidden = false ; autoHide.stop() } 
            else { autoHide.start() }
        }
    }

    Loader {
        id: startMenu
        source: "StartMenu/StartMenu.qml"
        active: false
        asynchronous: false // Force synchronous loading so item properties exist immediately

        onLoaded: {
            // item.x = window.x;
            // startMenu.item.x = ( screen.width / 2 ) - ( startMenu.item.width / 2 )

            // item.y = window.y - item.height;

            // popupAnim.target = item;
            // popupAnim.to = window.y - item.height - 15;
            // popupAnim.start();
        }
    }

    // NotificationArea {}

    // width: dock.width
}
