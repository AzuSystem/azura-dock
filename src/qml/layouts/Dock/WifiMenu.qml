import QtQuick
import QtQuick.Controls
import QtQuick.Window

Window {
	id: wifiMenu
	width: 250
	height: 200
	color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint
    x: isSpacePresent ? screen.width - width : ( screen.width + window.width ) / 2 - width + 5
    y: isSpacePresent ? screen.height - height : window.y - height - 15

    property bool isSpacePresent: false
    

	Rectangle {
		anchors.fill: parent
		color: "#801E1122"
		border.color: "#20ffffff"
		border.width: 1
		radius: 12

		Row {
			leftPadding: 8
			rightPadding: 8
			topPadding: 8
			spacing: 16

			Column {
				anchors.verticalCenter: parent.verticalCenter

				Text {
					text: "hii, for now just use `nmtui`.\nThis menu should be ready\nin the next build.\nPlease understand... ^^''"
					color: "white"
				}

				// Text {
				// 	text: "Username"
				// 	color: "white"
				// 	font.pixelSize: 20
				// 	font.weight: Font.Medium
				// }

				// Text {
				// 	text: "Uptime: 0h"
				// 	color: "white"
				// 	font.pixelSize: 15
				// 	font.weight: Font.Light
				// 	opacity: 0.5
				// }
			}
		}

	}
}
