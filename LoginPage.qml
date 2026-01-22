// LoginPage.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Item {
    id: loginPage
    property var goToHome

    property int flag


    Rectangle {
        anchors.fill: parent
        color: "white"  // full-page background
        id:adminpro

        ColumnLayout {
            anchors.fill: parent
            spacing: 20

            // Renesas Banner
            Rectangle {
                Layout.fillWidth: true
                height: 100
                color: "#292B97"  // Renesas blue

                Image {
                    anchors.centerIn: parent
                    source: "renesasWhiteLogo.png"  // or "assets/renesas_logo.png"
                    fillMode: Image.PreserveAspectFit
                    height: 80  // or whatever fits nicely inside the banner
                }
            }

            // Spacer to center login form vertically
            Item {
                Layout.fillHeight: true
                Layout.preferredHeight: 1
            }

            ColumnLayout {
                id: loginInputColumn
                Layout.alignment: Qt.AlignHCenter
                spacing: 10

                Text {
                    id: invalidUsernametext
                    text: qsTr("Invalid Username or password")
                    color: "red"
                    visible: false
                }
                TextField {
                    id: usercheckField
                    placeholderText: "Username"
                    Layout.preferredWidth: 250
                }
                TextField {
                    id: usernameField
                    placeholderText: "Dev_ID"
                    Layout.preferredWidth: 250
                }


                TextField {
                    id: passwordField
                    placeholderText: "Password"
                    echoMode: TextInput.Password
                    Layout.preferredWidth: 250
                }

                RowLayout{
                    Layout.alignment: Qt.AlignHCenter
                    id:adminvisible

                    Loader {
                        id: userLoader
                        anchors.fill: parent
                        visible: false
                    }

                    Button {
                        text: "Admin Login"
                        // Layout.alignment: Qt.AlignHCenter
                        id: loginButton
                        onClicked: {
                            flag=0
                            loginUser(usernameField.text, passwordField.text,usercheckField.text,flag)
                            // if ((usernameField.text === "admin" && passwordField.text === "password")) {
                            //     if (goToHome) goToHome()
                            // } else {
                            //     invalidUsernametext.visible = true
                            //     console.log("Invalid login")
                            // }
                        }
                    }

                    Button{
                        text: "Create Account"
                        id: createAccountButton
                        // Layout.alignment: Qt.AlignHCenter
                        onClicked: {

                            // loginInputColumn.visible = false

                            // userLoader.source = Qt.resolvedUrl("CreateNewUser.qml")
                            // userLoader.visible = true
                            // createAccountButton.visible=false
                            // loginButton.visible = false
                            // usernameField.visible = false
                            // passwordField.visible = false

                            loginInputColumn.visible = false
                            createInputColumn.visible = true


                        }
                    }

                    Button{
                        text: "User Login"
                        id: adminAccountButton
                        // Layout.alignment: Qt.AlignHCenter
                        onClicked: {
                             flag=1

                            console.log(flag)
                            // loginSuccess(usernameField.text)
                             loginUser(usernameField.text, passwordField.text,usercheckField.text,flag)
                            // loginInputColumn.visible = false

                            // userLoader.source = Qt.resolvedUrl("CreateNewUser.qml")
                            // userLoader.visible = true
                            // createAccountButton.visible=false
                            // loginButton.visible = false
                            // usernameField.visible = false
                            // passwordField.visible = false

                           // loginInputColumn.visible = false
                           // createInputColumn.visible = false
                           // adminInputColumn.visible = true


                        }
                    }
                }
            }

            ColumnLayout {
                id: adminInputColumn
                Layout.alignment: Qt.AlignHCenter
                spacing: 10
                visible: false

                Text {
                    id: invalidadmintext
                    text: qsTr("Invalid Username or password")
                    color: "red"
                    visible: false
                }

                TextField {
                    id: adminusernameField
                    placeholderText: "Device_ID"
                    Layout.preferredWidth: 250
                }


                TextField {
                    id: adminpasswordField
                    placeholderText: "Password"
                    echoMode: TextInput.Password
                    Layout.preferredWidth: 250
                }

                RowLayout{
                    Layout.alignment: Qt.AlignHCenter

                    Button {
                        text: "User Login"
                        // Layout.alignment: Qt.AlignHCenter
                        id: adminloginButton
                        onClicked: {

                            loginUser(adminusernameField.text, adminpasswordField.text)
                            // if ((usernameField.text === "admin" && passwordField.text === "password")) {
                            //     if (goToHome) goToHome()
                            // } else {
                            //     invalidUsernametext.visible = true
                            //     console.log("Invalid login")
                            // }
                        }
                    }

                    Button{
                        text: "Cancel"
                        id: adminCancelButton
                        // Layout.alignment: Qt.AlignHCenter
                        onClicked: {

                            // loginInputColumn.visible = false

                            // userLoader.source = Qt.resolvedUrl("CreateNewUser.qml")
                            // userLoader.visible = true
                            // createAccountButton.visible=false
                            // loginButton.visible = false
                            // usernameField.visible = false
                            // passwordField.visible = false

                            adminInputColumn.visible = false
                            loginInputColumn.visible = true
                            createInputColumn.visible = false


                        }
                    }
                }
            }

            ColumnLayout {
                id: createInputColumn
                Layout.alignment: Qt.AlignHCenter
                spacing: 10
                visible: false

                // Text {
                //     id: invalidUsernametext
                //     text: qsTr("Invalid Username or password")
                //     color: "red"
                //     visible: false
                // }
                TextField {
                    id: createusernameField
                    placeholderText: "Username"
                    Layout.preferredWidth: 250
                }

                TextField {
                    id: createpasswordField
                    placeholderText: "Password"
                    echoMode: TextInput.Password
                    Layout.preferredWidth: 250
                }


                TextField {
                    id: createdevidField
                    placeholderText: "Dev_ID"
                    Layout.preferredWidth: 250
                }




                RowLayout{
                    Layout.alignment: Qt.AlignHCenter

                    // Loader {
                    //     id: userLoader
                    //     anchors.fill: parent
                    //     visible: false
                    // }

                    Button {
                        text: "Create"
                        // Layout.alignment: Qt.AlignHCenter
                        id: createButton
                        onClicked: {

                            console.log("create user")
                            createUser(createdevidField.text, createpasswordField.text,createusernameField.text)
                            // loginUser(usernameField.text, passwordField.text)
                            // if ((usernameField.text === "admin" && passwordField.text === "password")) {
                            //     if (goToHome) goToHome()
                            // } else {
                            //     invalidUsernametext.visible = true
                            //     console.log("Invalid login")
                            // }
                        }
                    }

                    Button{
                        text: "Update"
                        id: updateAccountButton
                        // Layout.alignment: Qt.AlignHCenter
                        onClicked: {

                            // loginInputColumn.visible = false

                            updateUser(createdevidField.text, createpasswordField.text,createusernameField.text)
                             console.log("update user")

                        }
                    }

                    Button {
                        text: "Cancel"
                        onClicked: {
                            // loginPageLoader.visible = true
                            // loginPage.loginInputColumn.visible = true
                            console.log("cancel")
                            createInputColumn.visible = false
                            loginInputColumn.visible = true
                            createpasswordField.visible=true
                            createusernameField.visible=true

                        }
                    }
                    Button {
                        text: "Delete"

                        // onClicked: {
                        //     if (flag === 0) {
                        //         createdevidField.visible = true
                        //         createpasswordField.visible = false
                        //         createusernameField.visible = false
                        //         console.log("First click - show only Dev_ID field")
                        //         flag = 1
                        //     } else {
                        //         console.log("Second click - deleting user with id:", createdevidField.text)
                        //         deleteUser(createdevidField.text)
                        //         console.log("Second click - deleted user")
                        //         flag = 0
                        //     }
                        onClicked: {
                         deleteUser(createdevidField.text)
                        }

                    }
                }
            }


            // Spacer at bottom
            Item {
                Layout.fillHeight: true
            }
        }
    }
      Loader{
                      id: pageLoader
                      anchors.fill: parent
                      height: 300
      }

    function loginUser(id, password,user,flag) {
        console.log("Attempting login for:", id);

        var xhr = new XMLHttpRequest();
        xhr.open("POST", "https://15va4c5vs5.execute-api.ap-south-1.amazonaws.com/dev/randomchasefunc");
        xhr.setRequestHeader("Content-Type", "application/json");

        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                console.log("Response status:", xhr.status);
                console.log("Response text:", xhr.responseText);

                if (xhr.status === 200) {
                    var response = JSON.parse(xhr.responseText);

                    if (response.userExists === true) {
                        console.log("Login successful");
                        if(flag===0)
                        {
                           if (goToHome) goToHome();
                        }
                        else
                        {   adminpro.visible = false;  // Hide login background, etc.
                            pageLoader.visible = true; // Show loader
                            pageLoader.setSource("admin.qml", { userid: usernameField.text });


                        }
                    } else {
                        console.log("User not found, prompting to create");
                        invalidUsernametext.visible = true;
                        invalidadmintext.visible = true;
                    }
                } else if (xhr.status === 404) {
                    invalidUsernametext.visible = true;
                    invalidadmintext.visible = true;
                } else {
                    alert("Error: " + xhr.status);
                }
            }
        };

        xhr.onerror = function () {
            console.log("Network or CORS error.");
        };

        var payload = JSON.stringify({
            id: id,
            name: password,
            newuser:user
        });

        console.log("Sending payload:", payload);
        xhr.send(payload);
    }

    function createUser(id, password,username) {
        console.log("Attempting to create user:", username);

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
            id: id,
            name: password,
            user:username
        });

        console.log("Sending payload:", payload);
        xhr.send(payload);
    }
    //deleting createUser:
    function deleteUser(id) {
        console.log("Attempting to delete user with id:", id);

        var xhr = new XMLHttpRequest();
        xhr.open("DELETE", "https://15va4c5vs5.execute-api.ap-south-1.amazonaws.com/dev/randomchasefunc?id=" + encodeURIComponent(id));
        xhr.setRequestHeader("Content-Type", "application/json");

        xhr.onreadystatechange = function () {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                console.log("Response status:", xhr.status);
                console.log("Response text:", xhr.responseText);

                if (xhr.status === 200) {
                    try {
                        var response = JSON.parse(xhr.responseText);
                        console.log("User deleted successfully:", response);
                        deletedpopup.open(); // Open popup or show confirmation
                    } catch (e) {
                        console.log("️ Invalid JSON response");
                    }
                } else if (xhr.status === 404) {
                    alert("User not found.");
                } else {
                    alert("Failed to delete user. Status: " + xhr.status);
                }
            }
        };

        xhr.onerror = function () {
            console.log("Network or CORS error.");
            alert("Network error occurred.");
        };

        // // Payload with only id
        // var payload = JSON.stringify({
        //     id: id
        // });


        xhr.send();
    }


    function updateUser(id, password, username) {
        console.log("Attempting to update user:", username);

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
                        console.log("User updated successfully:", response);
                        updatepop.open();

                    } catch (e) {
                        console.log("️ Invalid JSON response");
                    }
                } else {
                    alert("Failed to update user. Status: " + xhr.status);
                }
            }
        };

        xhr.onerror = function () {
            console.log("Network or CORS error.");
            alert("Network error occurred.");
        };

        // Payload structure matching createUser
        var payload = JSON.stringify({
            id: id,
            name: password,
            user: username
        });

        console.log("Sending payload:", payload);
        xhr.send(payload);
    }



}
