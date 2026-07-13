import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
	id: main
	anchors.fill: parent
	color: "transparent"

	Item {
		id: headerItem
		anchors.horizontalCenter: parent.horizontalCenter
		width: main.width - ((main.width / 30) * 2)
		height: main.width / 7.5

		Image {
			anchors.left: parent.left
			anchors.verticalCenter: parent.verticalCenter
			height: parent.height / 1.5
			source: "images/icon_back.svg"
			fillMode: Image.PreserveAspectFit
			asynchronous: true
			MouseArea {
				anchors.fill: parent
				onClicked: { root.cleanUp(); view.currentIndex = 0; }
			}
		}
		Label {
			anchors.centerIn: parent
			font.bold: true
			font.pixelSize: parent.height * 0.4
			text: root.translate(19).toUpperCase()
		}
		Image {
			anchors.right: parent.right
			anchors.verticalCenter: parent.verticalCenter
			height: parent.height / 1.5
			source: "images/icon_add.svg"
			fillMode: Image.PreserveAspectFit
			asynchronous: true
			MouseArea {
				anchors.fill: parent
				onClicked: {
					root.serverSelectedToEdit = 0;
					root.profileScreen = true;
				}
			}
		}
	}


	Label {
		id: serverSelectionLabel
		anchors.top: headerItem.bottom
		anchors.topMargin: parent.height / 9
		anchors.horizontalCenter: parent.horizontalCenter
		color: "black"
		font.pixelSize: parent.height / 30
		text: root.translate(20) + ":"
	}
	ListView {
		id: serverSelection
		anchors.top: serverSelectionLabel.bottom
		anchors.topMargin: main.width / 40
		anchors.left: parent.left
		anchors.leftMargin: main.width / 10
		anchors.right: parent.right
		anchors.rightMargin: main.width / 10
		anchors.bottom: parent.bottom
		anchors.bottomMargin: main.width / 40
		spacing: main.width / 50
		clip: true

		boundsBehavior: Flickable.StopAtBounds
		flickableDirection: Flickable.VerticalFlick

		model: appSettings.appServers
		delegate: serverSelection_content
		header: serverSelection.count > 0 ? null : serverSelection_footer

		Component {
			id: serverSelection_content

			Rectangle {
				width: serverSelection.width
				height: main.width / 7.5
				radius: height / 10
				gradient: Gradient {
					GradientStop { position: 0.0; color: root.colorScheme[appSettings.appServers[index]["color"]]["colorLow"]; }
					GradientStop { position: 1.0; color: root.colorScheme[appSettings.appServers[index]["color"]]["colorHigh"]; }
				}
				border.color: root.colorScheme[appSettings.appServers[index]["color"]]["colorBorder"]
				border.width: 2

				Label {
					anchors.centerIn: parent
					color: "#4A4A4A"
					font.pixelSize: parent.height / 2.25
					text: appSettings.appServers[index]["description"]
				}
				MouseArea {
					anchors.fill: parent
					onClicked: {
						root.serverSelectedToEdit = index+1;
						root.profileScreen = true;
					}
				}
			}
		}

		Component {
			id: serverSelection_footer

			Label {
				width: serverSelection.width
				height: main.width / 7.5
				color: "#7F7F7F"
				horizontalAlignment: Text.AlignHCenter
				verticalAlignment: Text.AlignTop
				font.pixelSize: height / 2.5
				text: root.translate(21)
			}
		}
	}


}
