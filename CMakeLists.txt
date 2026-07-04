cmake_minimum_required(VERSION 3.16)

project(snake-qml VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.4 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup()

# 创建可执行目标程序
qt_add_executable(appsnake-qml
    main.cpp
)

# 给可执行程序绑定一个QML模块
qt_add_qml_module(appsnake-qml
    URI snake-qml
    VERSION 1.0
    QML_FILES
        Main.qml
        TitlePage.qml
        DifficultyPage.qml
        GamePage.qml
        GameOverDialog.qml
        PauseDialog.qml
        VictoryDialog.qml

)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appsnake-qml PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appqml-snake
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appsnake-qml
    PRIVATE Qt6::Quick Qt6::QuickControls2
)

include(GNUInstallDirs)
install(TARGETS appsnake-qml
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
