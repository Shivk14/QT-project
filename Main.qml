import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 1200
    height: 600
    title: qsTr("Renesas EToll")

    // StackView {
    //     id: stackView
    //     anchors.fill: parent
    //     initialItem: Qt.resolvedUrl("frontendPage.qml")
    // }

    Loader {
        id: pageLoader
        anchors.fill: parent
        source: "FrontendPage.qml"
    }
}
