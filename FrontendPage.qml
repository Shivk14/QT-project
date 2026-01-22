// Frontend.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    anchors.fill: parent
    property int currentPage: 0 // 0 = login, 1 = home, 2 = settings
    property bool homeLoaded: false
    property bool adminLoaded: false

    ColumnLayout {
        anchors.fill: parent

        ToolBar {
            id: toolbar
            Layout.fillWidth: true
            visible: currentPage !== 0

            RowLayout {
                ToolButton {
                    icon.source: "home.png"
                    // icon.width: 20
                    // icon.height: 20
                    onClicked: currentPage = 1
                }

                ToolButton {
                    icon.source: "settingsIcon.png"
                    // icon.width: 20
                    // icon.height: 20
                    onClicked: currentPage = 2
                }

                // // Spacer to push login button to right
                Item {
                    Layout.fillWidth: true
                    // Layout.preferredWidth: 1050
                }

                ToolButton {
                    id: loginButton
                    icon.source: "loginIcon.png"  // Use your actual icon path
                    // icon.width: 20
                    // icon.height: 20
                    onClicked: userMenu.visible = !userMenu.visible
                }

                // Login Icon Button (right top corner)
                // Item {
                //     id: loginWrapper
                //     Layout.preferredWidth: loginButton.implicitWidth
                //     Layout.alignment: Qt.AlignHCenter

                //     ToolButton {
                //         id: loginButton
                //         icon.source: "loginIcon.png" // Replace with actual path
                //         onClicked:   userMenu.visible = !userMenu.visible   //console.log("login Button Clicked")      //userMenu.visible = !userMenu.visible
                //     }

                // }
            }
        }


        Loader {
            id: pageLoader
            source: "LoginPage.qml"
            visible: currentPage === 0
            active: currentPage === 0
            Layout.fillWidth: true
            Layout.fillHeight: true

            onLoaded: {
                if (pageLoader.item) {
                    if (pageLoader.item.hasOwnProperty("goToHome")) {
                        pageLoader.item.goToHome = function() {
                            currentPage = 1
                            homeLoaded = true
                        }
                    }

                    if (pageLoader.item.hasOwnProperty("goToAdmin")) {
                        pageLoader.item.goToAdmin = function() {
                            currentPage = 2
                            adminLoaded = true
                        }
                    }
                }
            }
        }


        // Load both pages once, keep alive
        Item {
            id: homeWrapper
            visible: currentPage === 1
            Layout.fillWidth: true
            Layout.fillHeight: true

            Loader {
                id: homeLoader
                source: homeLoaded ? "homePage.qml" : ""
                active: homeLoaded  // always active after login
                anchors.fill: parent
            }
        }

        Loader {
            id: page2Loader
            source: "settingsPage.qml"
            active: currentPage === 2
            visible: currentPage === 2
            Layout.fillWidth: true
            Layout.fillHeight: true
        }
    }

    MouseArea {
        id: overlayMouseArea
        anchors.fill: parent
        visible: userMenu.visible
        z: 999
        hoverEnabled: true
        onClicked: {
            // Close the menu only if clicked outside the menu
            if (!userMenu.containsMouse) {
                userMenu.visible = false
            }
        }
    }

    Rectangle {
        id: userMenu
        width: 220
        visible: false
        color: "#80000000"  // semi-transparent black
        radius: 8
        z: 1000
        x: loginButton.x
        y: toolbar.height + 4

        // Adjust height based on number of items
        property var menuItems: ["Login with different ID", "Change Password", "Change Device"]
        height: menuItems.length * 38 + 20  // 38 per item + padding

        Column {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 6

            Repeater {
                model: userMenu.menuItems

                delegate: Rectangle {
                    width: userMenu.width - 20
                    height: 32
                    radius: 4
                    color: mouseArea.containsMouse ? "#a0000000" : "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: modelData
                        color: "white"
                        font.pixelSize: 14
                    }

                    MouseArea {
                        id: mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            console.log("Clicked:", modelData)
                            // Add specific logic here for each option
                            userMenu.visible = false
                        }
                    }
                }
            }
        }
    }


}
