cmake_minimum_required(VERSION 3.16)

project(Qml_test1 VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Positioning Location Core Gui Qml)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appQml_test1
    main.cpp
)

# qt_add_resources(appQml_test1 "resources.qrc"
#     PREFIX "/"
#         FILES
#             calibration.jpg
#             car_icon.png
#             home.png
#             map.qml
#             Main.qml
#             frontendPage.qml
#             homePage.qml
#             settingsPage.qml
#         )

qt_add_qml_module(appQml_test1
    URI Qml_test1
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES homePage.qml
        QML_FILES settingsPage.qml

    RESOURCES
        home.png
        settingsIcon.png
        car_icon.png
        QML_FILES AWSData.qml
        QML_FILES MapView.qml
        QML_FILES LoginPage.qml
        QML_FILES FrontendPage.qml
        RenesasElectronicslogo.png
        renesasWhiteLogo.png
        loginIcon.png
        QML_FILES DateAndTimePage.qml
        QML_FILES CreateNewUser.qml
        QML_FILES
        QML_FILES
        QML_FILES admin.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appQml_test1 PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appQml_test1
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appQml_test1
    PRIVATE
    Qt6::Quick
    Qt6::Positioning
    Qt6::Location
    Qt6::Core
    Qt6::Gui
    Qt6::Qml
)

include(GNUInstallDirs)
install(TARGETS appQml_test1
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
