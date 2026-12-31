import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    Timer {
        interval: 15000
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Slide {
        Image {
            id: background1
            source: "slide1.png"
            width: 467; height: 263
            fillMode: Image.PreserveAspectCrop
            anchors.centerIn: parent
        }
        Text {
            anchors.horizontalCenter: background1.horizontalCenter
            anchors.top: background1.bottom
            anchors.topMargin: 10
            text: qsTr("PaduaOS 2.3.1 Beta: inteligência artificial local e ferramentas de segurança no mesmo sistema.")
            wrapMode: Text.WordWrap
            width: 467
            horizontalAlignment: Text.Center
            color: "#0B1118"
            font.pixelSize: 13
        }
    }
}
