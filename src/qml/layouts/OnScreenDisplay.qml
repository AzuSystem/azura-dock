import QtQuick
import QtQuick.Controls
import QtQuick.Window
import org.kde.layershell 1.0 as LayerShell

Window {
	id: osd
	title: "Azura OSD"
	visible: true
	width: 420
	height: 50
	x: ( screen.width / 2 ) - ( width / 2 )
	y: 15
    flags: Qt.FramelessWindowHint | Qt.Tool
    color: "transparent"
    // opacity: 0

    property int volume: 80

    LayerShell.Window.anchors: LayerShell.Window.AnchorTop
    LayerShell.Window.layer: LayerShell.Window.LayerOverlay
    LayerShell.Window.margins.top: 15
    
    LayerShell.Window.exclusionZone: -1
    LayerShell.Window.keyboardInteractivity: LayerShell.Window.KeyboardInteractivityNone

    // Behavior on y {
    //     NumberAnimation { duration: 450; easing.type: Easing.InOutCubic }
    // }

    Behavior on opacity {
        NumberAnimation { duration: 450; easing.type: Easing.InOutCubic }
    }

    // function openPanel() {
    // 	visible = true
    //     osd.y = 50
    //     osd.opacity = 1
    // }

    // function closePanel() {
    //     osd.y = -height
    //     osd.opacity = 0
    // }

    Rectangle {
    	id: panel
    	width: parent.width
    	height: parent.height
        color: "#801E1122"
        border.width: 1
        border.color: "#20ffffff"
        radius: 12

        Row {
        	x: 16
            anchors.verticalCenter: parent.verticalCenter
            spacing: 10

        	Image {
        		width: 28
        		height: 28
        		source: "../assets/icons/volume/high.svg"
        	}

        	Rectangle {
        		width: 300 // 300 is basically just 100% volume, change the value of the child
        		height: parent.height
    			color: "transparent"

	        	// Rectangle {
	        	// 	width: parent.width * ( volume / 100 )
	        	// 	height: 4
	        	// 	color: "#ffffffff"
	        	// 	radius: 14
            	// 	anchors.verticalCenter: parent.verticalCenter


        		// }

                Slider {
                    width: parent.width
                    height: 4
                    value: volume
                    to: 100
                    anchors.verticalCenter: parent.verticalCenter

                    background: Rectangle {
                        width: parent.visualPosition * parent.width
                        radius: 2
                        color: "white"

                        Behavior on width {
                            NumberAnimation {
                                duration: 250
                                easing: Easing.OutQuart
                            }
                        }
                    }

                    handle: Item {}
                }

                Rectangle {
                    width: parent.width
                    height: 4
                    color: "#20000000"
                    radius: 14
                    anchors.verticalCenter: parent.verticalCenter
                }
        	}

        	Text {
        		id: value
        		text: "100%"
        		color: "#ffffffff"
                font.weight: Font.Medium
                font.pixelSize: 14
                height: parent.height
            	horizontalAlignment: Text.AlignRight 
                verticalAlignment: Text.AlignVCenter
                opacity: 1
        	}
	    }
    }
}