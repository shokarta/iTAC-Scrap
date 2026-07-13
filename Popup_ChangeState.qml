import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Dialog {
	id: changeStateDialog
	anchors.centerIn: parent
	padding: root.width / 40
	width: root.width * 0.9
	height: root.width / 7.5 + root.width / 4 + root.width / 7.5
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
	}

	// HEADER
	header: Item {
		id: headerRect_changeStateDialog
		anchors.top: parent.top
		anchors.left: parent.left
		anchors.right: parent.right
		height: root.width / 7.5

		Item {
			anchors.top: parent.top
			anchors.left: parent.left
			anchors.bottom: parent.bottom
			width: height
		}
		Label {
			id: headline_changeStateDialog
			anchors.centerIn: parent
			horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
			color: "black"
			font.pixelSize: parent.height / 3
			font.bold: true
			text: root.translate(2)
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
				onClicked: { root.operationToChange = {}; root.changeStateScreen = false; }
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
	contentItem: Text {
		id: contentRect_changeStateDialog
		anchors.left: parent.left; anchors.leftMargin: root.width / 40
		anchors.right: parent.right; anchors.rightMargin: root.width / 40
		wrapMode: Text.Wrap
		height: root.width / 4
		verticalAlignment: Text.AlignVCenter
		horizontalAlignment: Text.AlignHCenter
		color: "black"
		font.pixelSize: height / 4.25
		text: root.translate(3) + ":" + "<br>" + (root.operationToChange ? root.operationToChange["serialNumber"] : "") + "<br>" + root.translate(4) + ":"
	}

	// FOOTER
	footer: RowLayout {
		id: footerRect_changeStateDialog
		anchors.left: parent.left
		anchors.right: parent.right
		anchors.bottom: parent.bottom
		height: root.width / 7.5
		spacing: root.width / 40

		// CANCEL Button
		Rectangle {
			id: buttonCancel_changeStateDialog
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
				text: "SCRAP"
			}
			MouseArea {
				anchors.fill: parent
				onClicked: {
					if (root.trUploadState(2)) {

						root.dataCleanUp();
						root.operationToChange = {};
						root.trGetSerialNumberHistoryData(view_overview.children[0].serialNumberInput);		// 70150242-2778951-G11-01-000002

						var uniqueWorkOrders = root.getUniqueField(root.rawOutput_snHistory, "WORKORDER_NUMBER");
						for (var i=0; i<uniqueWorkOrders.length; i++) {
							root.mdataGetWorkplanData(uniqueWorkOrders[i]);
						}

						root.mergeWorkplanWithBookings(rawOutput_workplan, rawOutput_snHistory);

						root.changeStateScreen = false;
					}
				}
			}
		}

		// CONFIRM Button
		Rectangle {
			id: buttonConfirm_changeStateDialog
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
				text: "PASS"
			}
			MouseArea {
				anchors.fill: parent
				onClicked: {
					if (root.trUploadState(0)) {

						root.dataCleanUp();
						root.operationToChange = {};
						root.trGetSerialNumberHistoryData(view_overview.children[0].serialNumberInput);		// 70150242-2778951-G11-01-000002

						var uniqueWorkOrders = root.getUniqueField(root.rawOutput_snHistory, "WORKORDER_NUMBER");
						for (var i=0; i<uniqueWorkOrders.length; i++) {
							root.mdataGetWorkplanData(uniqueWorkOrders[i]);
						}

						root.mergeWorkplanWithBookings(rawOutput_workplan, rawOutput_snHistory);

						root.changeStateScreen = false;
					}
				}
			}
		}
	}
}
