# SPDX-FileCopyrightText: (C) 2024 Jiri Zaloudek <shokarta@gmail.com>
# SPDX-License-Identifier: MIT

cmake_minimum_required(VERSION 3.29)

set(PROJECT_VERSION 1.0.0)
set(PROJECT "iTAC_scrap")
set(MY_APP_REVERSE_DNS_IDENTIFIER "com.zf.itac_scrap")
project(${PROJECT} VERSION ${PROJECT_VERSION} LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_INCLUDE_CURRENT_DIR ON)


find_package(Qt6 COMPONENTS Core REQUIRED)
find_package(Qt6 COMPONENTS Multimedia REQUIRED)
find_package(Qt6 COMPONENTS Quick REQUIRED)


qt_add_executable(${PROJECT}
    main.cpp
)

set(VAR_PROJECT_NAME 			${PROJECT})
set(VAR_PROJECT_DNS_IDENTIFIER	${MY_APP_REVERSE_DNS_IDENTIFIER})
set(VAR_PROJECT_VERSION			${PROJECT_VERSION})
set(VAR_PROJECT_VERSION_PATCH	${PROJECT_VERSION_PATCH})

# pass values to main.cpp
target_compile_definitions(${PROJECT} PRIVATE APP_APPLICATIONNAME="${PROJECT}")
target_compile_definitions(${PROJECT} PRIVATE APP_ORGANIZATIONNAME="${PROJECT}")
target_compile_definitions(${PROJECT} PRIVATE APP_ORGANIZATIONDOMAIN="${VAR_PROJECT_DNS_IDENTIFIER}")
target_compile_definitions(${PROJECT} PRIVATE APP_VERSION="${VAR_PROJECT_VERSION}")


qt_add_qml_module(${PROJECT}
    URI ${PROJECT}
    VERSION ${PROJECT_VERSION}
    RESOURCE_PREFIX /

    QML_FILES
        Main.qml

        View_InitialScreen.qml
        View_AppSettings.qml
        View_Overview.qml

        Popup_Error.qml
        Popup_ChangeState.qml
        Popup_Language.qml
        Popup_Login.qml
        Popup_Profile.qml

        JavaScript_Errors.js

    RESOURCES
        android/AndroidManifest.xml

        fonts/ZFPrometo_A_Lt.ttf
        fonts/ZFPrometo_A_Md.ttf

        images/connecting.gif
        images/clear.png
        images/scan.png
        images/settings.gif

        images/flag_cs.png
        images/flag_de.png
        images/flag_en.png
        images/flag_es.png
        images/flag_fr.png
        images/flag_hu.png
        images/flag_it.png
        images/flag_ja.png
        images/flag_pl.png
        images/flag_pt.png
        images/flag_sk.png
        images/flag_sr.png

        images/icon_add.svg
        images/icon_back.svg
        images/icon_cancel.svg
        images/icon_delete.svg

        sounds/error.wav
        sounds/notification.wav
        sounds/ok.wav
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(${PROJECT} PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.zf.iTAC_scrap
#    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
#    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
#    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(${PROJECT}
    PRIVATE Qt6::Core
    PRIVATE Qt6::Multimedia
    PRIVATE Qt6::Quick
)

if(ANDROID)
    set_target_properties(${PROJECT} PROPERTIES QT_ANDROID_PACKAGE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/android")
#        https://bugreports.qt.io/browse/QTBUG-110326
#        set_target_properties(${PROJECT} PROPERTIES QT_ANDROID_TARGET_SDK_VERSION 29)
#        qt_android_generate_deployment_settings(${PROJECT})


# Sign password: iTAC_scrap
endif()

include(GNUInstallDirs)
install(TARGETS ${PROJECT}
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
