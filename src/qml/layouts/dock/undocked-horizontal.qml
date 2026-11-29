import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects
import QtQuick.Window
import org.kde.layershell 1.0 as LayerShell
import "../components"
    
Window {
    id: window
    visible: true
    width: screen.width * ( 80/100 )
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


    property date currentTime: new Date()
    property date currentDate: new Date()
    property bool allowAutoHide: true
    property bool autoHidden: false // the visibility of the dock itself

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

        onTriggered: { if (!autoHideMouseArea.containsMouse && !startMenu.active) { autoHidden = true } }
    }

    Rectangle {
        id: dock
        width: parent.width
        // width: contents.width + 12
        height: parent.height
        color: "#801E1122"
        border.width: 1
        border.color: "#20ffffff"
        radius: 12
        opacity: autoHidden ? 0 : 1

        Behavior on opacity {
            NumberAnimation {
                duration: 450
                easing.type: Easing.InQuart
            }

        }

        Item {
            width: window.width
            anchors.fill: parent
            Row {

                Button { // start button
                    width: window.height
                    height: window.height

                    background: Rectangle {
                        color: "#00000000"
                        MouseArea {
                            width: window.height
                            height: window.height
                            hoverEnabled: true
                            onEntered: parent.color = "#07ffffff"
                            onExited: parent.color = "#00000000"
                        }
                        radius: 12
                    }

                    
                    NumberAnimation { 
                        id: popupAnim;
                        property: "y";
                        duration: 500; 
                        easing.type: Easing.OutQuart 
                    }


                    onClicked: {
                        startMenu.active = !startMenu.active;
                    }



                    Image {
                        anchors.centerIn: parent
                        width: parent.width - 20
                        height: parent.height - 20
                        source: "../../assets/logo.png"
                    }
                }

                DividerV { // more like MalodyV :speaking_head:
                    anchors.verticalCenter: parent.verticalCenter
                }

                ListModel {
                    id: pinnedDock
                    ListElement {
                        iconSrc: "../assets/icons/dolphin.svg"
                    }

                    ListElement {
                        iconSrc: "../assets/icons/dolphin.svg"
                    }

                    ListElement {
                        iconSrc: "../assets/icons/dolphin.svg"
                    }

                    ListElement {
                        iconSrc: "../assets/icons/dolphin.svg"
                    }

                }

                ListView {
                    width: window.width - ( window.height - 1 ) - dockControls.width - 14 // done to excl. start button + divider.. wth is this code-
                    height: window.height
                    orientation: ListView.Horizontal
                    model: pinnedDock
                    spacing: 0
                    clip: true

                    // interactive: contentWidth > width // if the dock is full enough, then itll allow drag overshoot
                    // boundsBehavior: Flickable.StopAtBounds

                    ScrollBar.horizontal: ScrollBar {
                        policy: ScrollBar.AsNeeded
                    }

                    delegate: AppIcon {
                        iconSource: iconSrc
                    }
                }

            }
            Row {
                id: dockControls
                x: parent.width - width - 14
                spacing: 12
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: dock.right

                clip: false

                Item {
                    // why must i suffer with my buns code, making hacky solutions....
                    width: 1

                    DividerV {
                        x: -12
                        y: -5
                    }
                }

                Button {
                    width: 20
                    height: 20

                    background: Rectangle {
                        color: "#00000000"
                    }

                    Image {
                        anchors.centerIn: parent
                        width: parent.width + 2
                        height: parent.height + 2
                        source: "../../assets/icons/arrowup.svg"
                        layer.effect: DropShadow {
                            anchors.centerIn: parent
                            color: "#60ffffff"
                            radius: 24
                            spread: 0.0
                            samples: 64
                            horizontalOffset: 0
                            verticalOffset: 0
                        }
                        MouseArea {
                            width: window.height
                            height: window.height
                            hoverEnabled: true
                            onEntered: parent.layer.enabled = true
                            onExited: parent.layer.enabled = false
                        }
                    }
                }
                Button {
                    width: 20
                    height: 20

                    background: Rectangle {
                        color: "#00000000"
                    }

                    Image {
                        anchors.centerIn: parent
                        width: parent.width
                        height: parent.height
                        source: "../../assets/icons/volume/high.svg"
                        layer.effect: DropShadow {
                            anchors.centerIn: parent
                            color: "#60ffffff"
                            radius: 24
                            spread: 0.0
                            samples: 64
                            horizontalOffset: 0
                            verticalOffset: 0
                        }
                        MouseArea {
                            width: window.height
                            height: window.height
                            hoverEnabled: true
                            onEntered: parent.layer.enabled = true
                            onExited: parent.layer.enabled = false
                        }
                    }
                }
                Button {
                    width: 20
                    height: 20

                    background: Rectangle {
                        color: "#00000000"
                    }

                    Image {
                        anchors.centerIn: parent
                        width: parent.width
                        height: parent.height
                        source: "../../assets/icons/wifi/four.svg"
                        layer.effect: DropShadow {
                            anchors.centerIn: parent
                            color: "#60ffffff"
                            radius: 24
                            spread: 0.0
                            samples: 64
                            horizontalOffset: 0
                            verticalOffset: 0
                        }
                        MouseArea {
                            width: window.height
                            height: window.height
                            hoverEnabled: true
                            onEntered: parent.layer.enabled = true
                            onExited: parent.layer.enabled = false
                        }
                    }
                }

                Button {
                    width: 20
                    height: 20

                    background: Rectangle {
                        color: "#00000000"
                    }

                    Image {
                        anchors.centerIn: parent
                        width: parent.width
                        height: parent.height
                        source: "../../assets/icons/config.svg"
                        layer.effect: DropShadow {
                            anchors.centerIn: parent
                            color: "#60ffffff"
                            radius: 24
                            spread: 0.0
                            samples: 64
                            horizontalOffset: 0
                            verticalOffset: 0
                        }
                        MouseArea {
                            width: parent.width
                            height: parent.height
                            hoverEnabled: true
                            onEntered: parent.layer.enabled = true
                            onExited: parent.layer.enabled = false
                        }
                    }
                }

                Button {
                    width: 38
                    height: 20

                    background: Rectangle {
                        color: "#00000000"
                    }

                    Text {
                        id: time
                        anchors.centerIn: parent
                        // text: "25:00"
                        text: Qt.formatTime(currentTime, "hh:mm")
                        color: "#ffffff"
                        font.weight: Font.Medium
                        layer.effect: DropShadow {
                            anchors.centerIn: parent
                            color: "#60ffffff"
                            radius: 24
                            spread: 0.0
                            samples: 64
                            horizontalOffset: 0
                            verticalOffset: 0
                        }
                        MouseArea {
                            width: window.height
                            height: window.height
                            hoverEnabled: true
                            onEntered: parent.layer.enabled = true
                            onExited: parent.layer.enabled = false
                        }
                    }
                }

                Button {
                    width: 20
                    height: 20

                    background: Rectangle {
                        color: "#00000000"
                    }

                    Image {
                        anchors.centerIn: parent
                        width: parent.width
                        height: parent.height
                        source: "../../assets/icons/notification/read.svg"
                        layer.effect: DropShadow {
                            anchors.centerIn: parent
                            color: "#60ffffff"
                            radius: 24
                            spread: 0.0
                            samples: 64
                            horizontalOffset: 0
                            verticalOffset: 0
                        }
                        MouseArea {
                            width: window.height
                            height: window.height
                            hoverEnabled: true
                            onEntered: parent.layer.enabled = true
                            onExited: parent.layer.enabled = false
                        }
                    }
                }
            }
        }
    }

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
        source: "../StartMenu/StartMenu.qml"
        active: false
        asynchronous: false // Force synchronous loading so item properties exist immediately

        onLoaded: {
            // item.x = window.x;
            // startMenu.item.x = ( screen.width / 2 ) - ( startMenu.item.width / 2 )

            // item.y = window.y - item.height;

            popupAnim.target = item;
            popupAnim.to = window.y - item.height - 15;
            popupAnim.start();
        }
    }

    // width: dock.width
}
