import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import "Components"

Rectangle {
	id: dock
	anchors.fill: parent
	color: "#801E1122"
	border.width: 1
	border.color: "#20ffffff"
	radius: isDockFloating ? 12 : 0
	opacity: autoHidden ? 0 : 1
	clip: true

	Behavior on opacity {
		NumberAnimation {
			duration: 450
			easing.type: Easing.InQuart
		}

	}

	Row {
		Button {
			width: dock.height
			height: dock.height

			onClicked: {
				startMenu.active = !startMenu.active;
			}

			background: Rectangle {
				color: parent.hovered ? "#07ffffff" : "transparent"
				Image {
					anchors.centerIn: parent
					width: parent.width - 20
					height: parent.height - 20
					source: "../assets/logo.png"
				}
			}
		}

		DividerV { anchors.verticalCenter: parent.verticalCenter } // more like MalodyV :fire:^TREE(3)

		ListModel {
		    id: pinnedDockItems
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
		    // width: window.width - ( window.height - 1 ) - dockControls.width - 14 // done to excl. start button + divider.. wth is this code-
		    width: dock.width - 200
		    height: dock.height
		    orientation: ListView.Horizontal
		    model: pinnedDockItems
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

		DividerV { anchors.verticalCenter: parent.verticalCenter }

	}
}
