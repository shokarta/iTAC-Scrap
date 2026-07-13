import QtQuick
import QtQuick.Controls

Rectangle {
	id: errorDialog
	anchors.left: parent.left
		anchors.leftMargin: 25
	anchors.right: parent.right
		anchors.rightMargin: 25
	anchors.bottom: parent.bottom
		anchors.bottomMargin: 25
	opacity: 0

	height: root.width / 8

	color: root.languageScreen || root.loginScreen || root.profileScreen || root.changeStateScreen ? "#FF2733" : "#ED1C24"
	radius: height / 10
	border.color: root.languageScreen || root.loginScreen || root.profileScreen || root.changeStateScreen ? "#FF3D2A" : "#C42B1E"
	border.width: 2

	property string errorText: ""

	Label {
		anchors.fill: parent
		color: "#FFFFFF"
		font.pixelSize: parent.height / 3
		horizontalAlignment: Text.AlignHCenter
		verticalAlignment: Text.AlignVCenter
		wrapMode: Text.Wrap
		text: parent.errorText
	}

	Behavior on opacity {
		OpacityAnimator {
			duration: 500
			onFinished: errorDialog.errorText = "";
		}
	}

	property alias errorTimer: errTimer
	Timer {
		id: errTimer
		interval: 5000
		running: false
		repeat: false
		onTriggered: errorDialog.opacity = 0;
	}
}
