import QtQuick
import QtQuick.Controls
import QtQuick.Window
import org.kde.layershell 1.0 as LayerShell
import com.azusystem.azura

Window {
	id: osd
	title: "Azura OSD"
	visible: false
	width: 420
	height: 50
	x: ( screen.width / 2 ) - ( width / 2 )
	y: 15
	flags: Qt.FramelessWindowHint | Qt.Tool
	color: "transparent"
	// opacity: 0

	property int volume: rustBackend.currentSystemVolume

	property string volumeIcon: {
		switch(true) {
			case volume < 50:
				return "low.svg";
				break;
			case volume >= 50:
				return "high.svg";
				break;
			case volume = 0:
				return "off.svg"
				break;
			default:
				return "high.svg";
		}
	}

	LayerShell.Window.anchors: LayerShell.Window.AnchorTop
	LayerShell.Window.layer: LayerShell.Window.LayerOverlay
	LayerShell.Window.margins.top: 15
	
	LayerShell.Window.exclusionZone: -1
	LayerShell.Window.keyboardInteractivity: LayerShell.Window.KeyboardInteractivityNone

	// Behavior on y {
	//     NumberAnimation { duration: 450; easing.type: Easing.InOutCubic }
	// }

	PinnedList {
		id: rustBackend

		onCurrentSystemVolumeChanged: {
			osd.visible = true
			fadeTimer.restart()
		}
	}

	Behavior on opacity {
		NumberAnimation {
			duration: 450
			easing.type: Easing.InOutCubic
			// onRunningChanged: {
			// 	if ( osd.opacity = 0.0 ) {
			// 		osd.visible = false
			// 	} else {
			// 		osd.visible = true
 			// 	}
			// }
		}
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

	Timer {
		id: checkVolume
		interval: 250
		running: true
		repeat: true
		onTriggered: {
			rustBackend.refreshVolume()
			// console.log(volume)
		}
	}

    Timer {
		id: fadeTimer
        interval: 2000
        running: true
        onTriggered: osd.visible = false
    }

	Rectangle {
		id: panel
		width: parent.width
		height: parent.height
		color: "#801E1122"
		border.width: 1
		border.color: "#20ffffff"
		radius: 12

		Row {
			leftPadding: 16
			rightPadding: 16
			anchors.verticalCenter: parent.verticalCenter
			spacing: 10

			Image {
				width: 28
				height: 28
				source: "../assets/icons/volume/" + volumeIcon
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
					id: slider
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

			Item {
				width: 40
				height: parent.height
				Text {
					id: value
					text: Math.round(slider.value) + "%"
					color: "#ffffffff"
					font.weight: Font.Medium
					font.pixelSize: 14
					anchors.verticalCenter: parent.verticalCenter
					anchors.right: parent.right
				}
			}

		}
	}
	Component.onCompleted: {
		console.log(volume)
	}
}