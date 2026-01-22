import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    anchors.fill: parent
    LoginPage{
        id: loginPage
        visible: false
    }

    Rectangle {
        anchors.fill: parent
        color: "white"
        visible: true

        ColumnLayout {
            id: createUserInputColumn
            anchors.centerIn: parent
            spacing: 10

            TextField {
                id: createUsernameField
                placeholderText: "User Name"
                Layout.preferredWidth: 250
            }

            TextField {
                id: createPasswordField
                placeholderText: "Password"
                echoMode: TextInput.Password
                Layout.preferredWidth: 250
            }

            TextField {
                id: createDeviceIDField
                placeholderText: "Device ID"
                Layout.preferredWidth: 250
            }

            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: 20  // space between the buttons

                Button {
                    text: "Create"
                    Dialog {
                        id: createdpopup
                        title: "User Creation"
                        modal: true
                        standardButtons: Dialog.Ok
                        onAccepted: {
                            console.log("User Created");
                        }
                        contentItem: Text {
                            text: "Created"
                            wrapMode: Text.WordWrap
                            padding: 20
                        }
                    }
                    // Dialog {
                    //     id: useExist
                    //     title: "UserExist"
                    //     modal: true
                    //     standardButtons: Dialog.Ok
                    //     onAccepted: {
                    //         console.log("User already Exist");
                    //     }
                    //     contentItem: Text {
                    //         text: "User Exists"
                    //         wrapMode: Text.WordWrap
                    //         padding: 20
                    //     }
                    // }
                    onClicked: {
                        createUser(usernameField.text, passwordField.text)
                    }
                }
                Button {
                    text: "Update"
                    Dialog {
                        id: updatepop
                        title: "Update"
                        modal: true
                        standardButtons: Dialog.Ok
                        onAccepted: {
                            console.log("Update done");
                        }
                        contentItem: Text {
                            text: "Updated"
                            wrapMode: Text.WordWrap
                            padding: 20
                        }
                    }
                    onClicked: {
                        updateUser(usernameField.text, passwordField.text)
                    }
                }

                Loader {
                    id: loginPageLoader
                    anchors.fill: parent
                    source: "LoginPage.qml"
                    visible: false
                }

                Button {
                    text: "Cancel"
                    onClicked: {
                        // loginPageLoader.visible = true
                        // loginPage.loginInputColumn.visible = true
                        createUserInputColumn.visible = false
                        loginPage.visible = true

                    }
                }
            }

        }
    }
    //create button function
    function createUser(name, password) {
        console.log("Attempting to create user:", name);

        var xhr = new XMLHttpRequest();
        xhr.open("PUT", "https://15va4c5vs5.execute-api.ap-south-1.amazonaws.com/dev/randomchasefunc");
        xhr.setRequestHeader("Content-Type", "application/json");

        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                console.log("Response status:", xhr.status);
                console.log("Response text:", xhr.responseText);

                if (xhr.status === 201 ) {
                    try {
                        var response = JSON.parse(xhr.responseText);
                        console.log("User created successfully:", response);
                        createdpopup.open();

                    } catch (e) {
                        console.log("️ Invalid JSON response");
                    }
                }
                else if ( xhr.status === 200) {
                    useExist.open();
                }
                else {
                    alert(" Failed to create user. Status: " + xhr.status);
                }
            }
        };

        xhr.onerror = function () {
            console.log(" Network or CORS error.");
            alert("Network error occurred.");
        };

        // Correct payload structure
        var payload = JSON.stringify({
            id: name,
            name: password
        });

        console.log("Sending payload:", payload);
        xhr.send(payload);
    }
    //update button function
    function updateUser(name, password) {
        console.log("Attempting to create user:", name);

        var xhr = new XMLHttpRequest();
        xhr.open("PUT", "https://15va4c5vs5.execute-api.ap-south-1.amazonaws.com/dev/randomchasefunc");
        xhr.setRequestHeader("Content-Type", "application/json");

        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                console.log("Response status:", xhr.status);
                console.log("Response text:", xhr.responseText);

                if (xhr.status === 200 || xhr.status === 201) {
                    try {
                        var response = JSON.parse(xhr.responseText);
                        console.log("Password Updated successfully:", response);
                        updatepop.open();

                    } catch (e) {
                        console.log("️ Invalid JSON response");
                    }
                } else {
                    alert(" Failed to Update user. Status: " + xhr.status);
                }
            }
        };

        xhr.onerror = function () {
            console.log(" Network or CORS error.");
            alert("Network error occurred.");
        };

        // Correct payload structure
        var payload = JSON.stringify({
            id: name,
            name: password
        });

        console.log("Sending payload:", payload);
        xhr.send(payload);
    }

}
