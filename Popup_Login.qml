import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
	id: loginDialog
	anchors.centerIn: parent
	padding: root.width / 40
	width: root.width * 0.85
	height: root.width / 7.5 + (root.width / 40 + root.width / 12.5 * 2 + contentRect_loginDialog.spacing * 1 + root.width / 40) + root.width / 7.5
	modal: true
	closePolicy: Popup.NoAutoClose

	// ALL Dialog
	background: Rectangle {
		id: popupBackground
		anchors.fill: parent
		color: "#EAEAEA"
		radius: root.width / 35
		border.color: "black"
		border.width: 2

		SequentialAnimation {
			id: errorAnimation
			loops: 1

			ColorAnimation {
				target: popupBackground
				property: "color"
				from: "#EAEAEA"
				to: "#E82A18"
				duration: 250
			}
			ColorAnimation {
				target: popupBackground
				property: "color"
				from: "#E82A18"
				to: "#EAEAEA"
				duration: 150
			}
		}
	}

	// HEADER
	header: Item {
		id: headerRect_loginDialog
		anchors.top: parent.top
		anchors.left: parent.left
		anchors.right: parent.right
		height: root.width / 7.5

		Label {
			id: headline_loginDialog
			anchors.centerIn: parent
			horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
			color: "black"
			font.pixelSize: parent.height / 3
			font.bold: true
			text: root.translate(1).toUpperCase()
		}
		Item {
			anchors.top: parent.top
			anchors.right: parent.right
			anchors.bottom: parent.bottom
			width: height

			Image {
				anchors.centerIn: parent
				sourceSize.height: parent.height / 4
				fillMode: Image.PreserveAspectFit
				asynchronous: true
				source: "images/icon_cancel.svg"
			}
			MouseArea {
				anchors.fill: parent
				onClicked: { root.cleanUp(); root.loginScreen = false; }
			}
		}
		Rectangle {
			anchors.left: parent.left
			anchors.right: parent.right
			anchors.bottom: parent.bottom
			color: "black"
			height: 2
		}
	}

	// CONTENT
	contentItem: ColumnLayout {
		id: contentRect_loginDialog
		anchors.left: parent.left; anchors.leftMargin: root.width / 40
		anchors.right: parent.right; anchors.rightMargin: root.width / 40
		spacing: root.width / 100

		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_loginDialog.width * 0.4
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(6) + ":"
			}
			TextField {
				id: usernameValue
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_loginDialog.width * 0.6
				verticalAlignment: TextField.AlignVCenter
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				inputMethodHints: Qt.ImhNoPredictiveText
			}
		}
		RowLayout {
			Layout.preferredHeight: root.width / 12.5
			spacing: 0

			Label {
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_loginDialog.width * 0.4
				verticalAlignment: Text.AlignVCenter
				font.pixelSize: parent.height / 2
				text: root.translate(7) + ":"
			}
			TextField {
				id: password
				Layout.fillHeight: true
				Layout.preferredWidth: contentRect_loginDialog.width * 0.6
				verticalAlignment: TextField.AlignVCenter
				leftPadding: height / 4
				font.pixelSize: parent.height / 2
				echoMode: TextInput.Password
				inputMethodHints: Qt.ImhHiddenText | Qt.ImhNoPredictiveText
				passwordMaskDelay: 1000
			}
		}
	}

	// FOOTER
	footer: RowLayout {
		id: footerRect_loginDialog
		anchors.left: parent.left
		anchors.right: parent.right
		anchors.bottom: parent.bottom
		height: root.width / 7.5
		spacing: root.width / 40

		// CANCEL Button
		Rectangle {
			id: buttonCancel_loginDialog
			Layout.alignment: Qt.AlignBottom
			Layout.bottomMargin: root.width / 40
			Layout.fillWidth: true
			Layout.leftMargin: root.width / 40
			Layout.preferredHeight: root.width / 10
			radius: root.width / 50
			gradient: Gradient {
				GradientStop { position: 0.0; color: "#E82A18" }
				GradientStop { position: 1.0; color: "#AC1B11" }
			}
			border.color: "#9C150F"
			border.width: 2

			Label {
				anchors.centerIn: parent
				color: "white"
				font.pixelSize: parent.height / 2.5
				text: root.translate(9)
			}
			MouseArea {
				anchors.fill: parent
				onClicked: {
					root.cleanUp();
					root.loginScreen = false;
					password.clear();
				}
			}
		}

		// CONFIRM Button
		Rectangle {
			id: buttonConfirm_loginDialog
			Layout.alignment: Qt.AlignBottom
			Layout.bottomMargin: root.width / 40
			Layout.fillWidth: true
			Layout.rightMargin: root.width / 40
			Layout.preferredHeight: root.width / 10
			radius: root.width / 50
			gradient: Gradient {
				GradientStop { position: 0.0; color: "#73C872"; }
				GradientStop { position: 1.0; color: "#28962A"; }
			}
			border.color: "#0F9B0F"
			border.width: 2

			Label {
				anchors.centerIn: parent
				color: "black"
				font.pixelSize: parent.height / 2.5
				text: root.translate(8)
			}
			MouseArea {
				anchors.fill: parent
				onClicked: {
					if (root.testConnection(usernameValue.text, password.text)) {
						root.user = usernameValue.text;
						root.password = password.text;
						root.loginScreen = false;
						view.currentIndex = 1;
					}
					password.clear();
				}
			}
		}
	}
}
