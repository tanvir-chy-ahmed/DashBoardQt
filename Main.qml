import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Controls.Material

ApplicationWindow {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    color: "#1b1b1b"

    RowLayout{
        id: mainrowlayout
        anchors.fill: parent
        spacing: 0


        //Left Page
        Page{
            id: leftSideBarPage
            Layout.preferredWidth:  0.3 * parent.width
            Layout.preferredHeight:  parent.height
            background: Rectangle{
                 color: "#1b1b1b"

            }

            header: Rectangle{
                height: 70
                width: parent.width
                color: "#1b1b1b"
                RowLayout{
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.rightMargin: 15
                    anchors.leftMargin: 15
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 5


                    Image{
                        Layout.preferredHeight: 32
                        Layout.preferredWidth: 32
                        source: "https://github.com/walid269/image/blob/main/logo.png?raw=true"
                        fillMode: Image.PreserveAspectFit
                    }

                    Label{
                        Layout.alignment: Qt.AlignVCenter
                        text: "PLACIFY"
                        color: "white"
                        font{
                            pointSize: 16
                            weight: Font.DemiBold

                        }
                    }

                    Item{
                        Layout.fillWidth: true

                    }

                    Image{
                        Layout.preferredHeight: 32
                        Layout.preferredWidth: 32
                        source: "https://github.com/walid269/image/blob/main/logo.png?raw=true"
                        fillMode: Image.PreserveAspectFit
                    }




                }



            }

            ListModel{
                id: sidebarListModel
                ListElement{
                    name:  "Dashboard"
                }

                ListElement{
                    name:  "Collection"
                }

                ListElement{
                    name:  "Statistics"
                }

                ListElement{
                    name:  "My Posts"
                }

                ListElement{
                    name:  "Admin Panel"
                }


                ListElement{
                    name:  "Add Item"
                }

            }

            ListView{
                anchors.leftMargin: 20
                anchors.rightMargin: 20

                id: sidebarListView
                anchors.fill: parent
                spacing: 10
                model: sidebarListModel
                delegate: sideBarListDelegate
                currentIndex: 0
                // onCurrentIndexChanged: {
                //     rightSideBarPage.text = sidebarListModel.get(sidebarListView.index).name
                // }
            }

            Component{
                id: sideBarListDelegate
                Rectangle{
                    required property string name
                    required property int index
                  height: 40
                  width: parent.width
                    radius: 10
                    color: index === sidebarListView.currentIndex ? "#5641f4" : sidebarItemMouseArea.containsMouse ? "grey" :"#1b1b1b"

                    Behavior on color{
                        ColorAnimation{duration: 200}
                    }

                    Text{
                        text: name
                        font.pointSize: 15
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 20
                        font.weight: font.Medium
                        color: "white"
                    }

                    MouseArea{
                        id: sidebarItemMouseArea
                        hoverEnabled: true
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: sidebarListView.currentIndex = index
                    }
                }

            }


            footer: Rectangle{
                color: "transparent"
                height: 100
                Rectangle{
                    anchors{
                        left: parent.left
                        right: parent.right
                        leftMargin: 15
                        rightMargin: 15
                        verticalCenter: parent.verticalCenter
                    }

                    height: 40
                    radius: 10
                    color: footerMouseArea.containsMouse ? Qt.darker("#5641f4",1.3) :   "#5641f4"

                    Behavior on color {

                        ColorAnimation {

                            duration: 200
                        }
                    }

                    Text{
                        text: "Add Item"
                        font.pointSize: 15
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 20
                        font.weight: font.Medium
                        color: "white"
                    }

                    MouseArea{
                        hoverEnabled: true
                        id: footerMouseArea
                        anchors.fill: parent

                    }
                }
            }
        }

        //Right Page
        Page{
            id: rightSideBarPage
            Layout.fillWidth: true
            Layout.fillHeight: true

            background: Rectangle{
                color: "#101010"
            }


            Text{
                id: rightPageText
                anchors.centerIn: parent
                text: sidebarListModel.get(sidebarListView.currentIndex).name
                font.pointSize: 15
                color: "white"

            }


        }





    }


}
