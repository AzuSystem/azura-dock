import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import QtQuick.Layouts
import com.azusystem.azura
import "Dock"

Rectangle {
	id: dock
	anchors.fill: parent
	color: "#801E1122"
	border.width: 1
	border.color: "#20ffffff"
	radius: isDockFloating ? 12 : 0
	opacity: autoHidden ? 0 : 1
	clip: true

	readonly property int dockControlsSize: 20

	property int volume: backend.currentSystemVolume

	// property string volumeIcon: {
	// 	switch(true) {
	// 		case volume < 50:
	// 			return "low.svg";
	// 			break;
	// 		case volume >= 50:
	// 			return "high.svg";
	// 			break;
	// 		case volume = 0:
	// 			return "off.svg"
	// 			break;
	// 		default:
	// 			return "high.svg";
	// 	}
	// }

	property string volumeIcon: "high.svg" // temporary

	// property bool isWifiMenuOpen: false

	Behavior on opacity {
		NumberAnimation {
			duration: 450
			easing.type: Easing.InQuart
		}
	}

	PinnedList { id: backend }

	RowLayout {
		anchors.fill: parent
		spacing: 0

		Button { // Start Button
			id: startButton
			Layout.preferredWidth: dock.height
			Layout.fillHeight: true
		    hoverEnabled: true

			onClicked: {
				startMenu.active = !startMenu.active;
			}

			background: Rectangle {
        		color: startButton.pressed ? "#20000000" : startButton.hovered ? "#07ffffff" : "transparent"

        		Behavior on color {
        		    ColorAnimation {
        		        duration: 100
        		        easing.type: Easing.InOutQuart
        		    }
        		}

				Image {
					anchors.centerIn: parent
					width: parent.width - 20
					height: parent.height - 20
					source: "../assets/logo.png"
        			scale: startButton.pressed ? 0.95 : startButton.hovered ? 1.05 : 1.0
					Behavior on scale {
					    NumberAnimation {
					        duration: 150
					        easing.type: Easing.OutCirc
					    }
					}
				}
			}
		}

		DividerV { Layout.alignment: Qt.AlignVCenter } // more like MalodyV :fire:^TREE(3)

		// ListModel {
		// 	id: pinnedDockItems
		// 	ListElement {
		// 		iconSrc: "../assets/icons/dolphin.svg"
		// 	}

		// 	ListElement {
		// 		iconSrc: "../assets/icons/dolphin.svg"
		// 	}

		// 	ListElement {
		// 		iconSrc: "../assets/icons/dolphin.svg"
		// 	}

		// 	ListElement {
		// 		iconSrc: "../assets/icons/dolphin.svg"
		// 	}
		// }

		ListView {
			// width: window.width - ( window.height - 1 ) - dockControls.width - 14 // done to excl. start button + divider.. wth is this code-
			Layout.fillWidth: true
			Layout.fillHeight: true
			orientation: ListView.Horizontal
			model: JSON.parse(backend.fetchPinnedDock())
			spacing: 0
			clip: true

			// interactive: contentWidth > width // if the dock is full enough, then itll allow drag overshoot
			// boundsBehavior: Flickable.StopAtBounds

			ScrollBar.horizontal: ScrollBar {
				policy: ScrollBar.AsNeeded
			}

			delegate: AppIcon {
				iconSource: modelData.icon
				filePath: modelData.path
			}
		}

		DividerV { Layout.alignment: Qt.AlignVCenter }

		Row {
			Layout.preferredHeight: dockControlsSize
			Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
			spacing: 10
			leftPadding: 10
			rightPadding: 14

			Button {
				width: dockControlsSize
				height: dockControlsSize

				background: Image {
					source: "../assets/icons/arrowup.svg"
					layer.enabled: parent.hovered ? true : false
					layer.effect: MultiEffect {
						shadowEnabled: true
						shadowColor: "#60ffffff"
						shadowBlur: 1
						blurMax: 24
						shadowHorizontalOffset: 0
						shadowVerticalOffset: 0
					}
				}
			}

			Button {
				width: dockControlsSize
				height: dockControlsSize

				background: Image {
					source: "../assets/icons/volume/" + volumeIcon
					layer.enabled: parent.hovered ? true : false
					layer.effect: MultiEffect {
						shadowEnabled: true
						shadowColor: "#60ffffff"
						shadowBlur: 1
						blurMax: 24
						shadowHorizontalOffset: 0
						shadowVerticalOffset: 0
					}
				}
			}

			Button {
				width: dockControlsSize
				height: dockControlsSize

				onClicked: wifiMenu.visible = !wifiMenu.visible

				background: Image {
					source: "../assets/icons/wifi/four.svg"
					layer.enabled: parent.hovered ? true : false
					layer.effect: MultiEffect {
						shadowEnabled: true
						shadowColor: "#60ffffff"
						shadowBlur: 1
						blurMax: 24
						shadowHorizontalOffset: 0
						shadowVerticalOffset: 0
					}
				}
			}

			Button {
				width: dockControlsSize
				height: dockControlsSize

				background: Image {
					source: "../assets/icons/config.svg"
					layer.enabled: parent.hovered ? true : false
					layer.effect: MultiEffect {
						shadowEnabled: true
						shadowColor: "#60ffffff"
						shadowBlur: 1
						blurMax: 24
						shadowHorizontalOffset: 0
						shadowVerticalOffset: 0
					}
				}
			}

			Button {
				width: 38
				height: dockControlsSize

				background: Item {
					Text {
            	        id: time
	                    anchors.centerIn: parent
	                    // text: "25:00"
	                    text: Qt.formatTime(currentTime, "hh:mm")
	                    color: "#ffffff"
	                    font.weight: Font.Medium

	                }
	                layer.enabled: parent.hovered ? true : false
	                layer.effect: MultiEffect {
	                	shadowEnabled: true
	                	shadowColor: "#60ffffff"
	                	shadowBlur: 1
	                	blurMax: 24
	                	shadowHorizontalOffset: 0
	                	shadowVerticalOffset: 0
	                }
				}
			}

			Button {
				width: dockControlsSize
				height: dockControlsSize

				background: Image {
					source: "../assets/icons/notification/read.svg"
					layer.enabled: parent.hovered ? true : false
					layer.effect: MultiEffect {
						shadowEnabled: true
						shadowColor: "#60ffffff"
						shadowBlur: 1
						blurMax: 24
						shadowHorizontalOffset: 0
						shadowVerticalOffset: 0
					}
				}
			}
		}
	}
}
