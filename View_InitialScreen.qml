import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
	id: main
	anchors.fill: parent
	color: "transparent"

	AnimatedImage {
		id: settings
		anchors.top: parent.top
		anchors.topMargin: main.width / 12.5
		anchors.left: parent.left
		anchors.leftMargin: main.width / 12.5
		height: main.width / 7.5
		source: "images/settings.gif"
		fillMode: Image.PreserveAspectFit
		asynchronous: true

		MouseArea {
			anchors.fill: parent
			onClicked: { view.currentIndex = 2; }
		}
	}

	RowLayout {
		id: languageLayout
		anchors.top: parent.top
		anchors.topMargin: main.width / 12.5
		anchors.right: parent.right
		anchors.rightMargin: main.width / 12.5
		height: main.width / 7.5
		spacing: main.width / 50

		Label {
			font.pixelSize: parent.height / 2.5
			color: "black"
			text: root.translate(31) + ":"
		}
		Rectangle {
			Layout.fillHeight: true
			Layout.preferredWidth: main.width / 5.5
			radius: height / 10
			gradient: Gradient {
				GradientStop { position: 0.0; color: "#f9a602" }
				GradientStop { position: 1.0; color: "#f77c00" }
			}
			border.color: "#DA7E01"
			border.width: 2

			Label {
				anchors.centerIn: parent
				color: "white"
				font.pixelSize: parent.height / 2.25
				text: appSettings.langST.toUpperCase()
			}
			MouseArea {
				anchors.fill: parent
				onClicked: root.languageScreen = true
			}
		}
	}

	Label {
		id: serverSelectionLabel
		anchors.top: languageLayout.bottom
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
		anchors.bottom: exitButton.top
		anchors.bottomMargin: main.width / 40
		spacing: main.width / 50
		clip: true

		boundsBehavior: Flickable.StopAtBounds
		flickableDirection: Flickable.VerticalFlick

		model: appSettings.appServers
		delegate: serverSelection_content
		footer: serverSelection.count > 0 ? null : serverSelection_footer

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
						root.serverSelected = index+1;
						root.loginScreen = true;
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


	Rectangle {
		id: exitButton
		anchors.bottom: versionLabel.top
		anchors.bottomMargin: main.width / 40
		anchors.left: parent.left
		anchors.leftMargin: main.width / 10
		anchors.right: parent.right
		anchors.rightMargin: main.width / 10
		height: main.width / 7.5
		radius: height / 10
		gradient: Gradient {
			GradientStop { position: 0.0; color: "#E82A18" }
			GradientStop { position: 1.0; color: "#AC1B11" }
		}
		border.color: "#9C150F"
		border.width: 2

		Label {
			anchors.centerIn: parent
			color: "white"
			font.pixelSize: parent.height / 2.25
			text: root.translate(29).toUpperCase()
		}
		MouseArea {
			anchors.fill: parent
			onClicked: Qt.quit()
		}
	}
	Label {
		id: versionLabel
		anchors.bottom: parent.bottom
		anchors.bottomMargin: parent.height / 20
		anchors.right: parent.right
		anchors.rightMargin: parent.height / 20
		color: "#7F7F7F"
		font.pixelSize: parent.height / 30
		text: root.translate(30) + " " + Application.version
	}

}
