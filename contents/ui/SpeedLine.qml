import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PlasmaComponents

RowLayout {
    id: lineRoot

    property string iconName: "go-up"
    property string speedText: "0 B/s"
    property string fontFamily: ""
    property int fontSize: 9
    property bool fontBold: false
    property bool fontItalic: false
    property string customColor: ""
    property bool compactVertical: false

    readonly property color effectiveColor: (customColor && customColor.length > 0)
        ? customColor
        : Kirigami.Theme.textColor

    readonly property string directionGlyph: iconName === "go-down" ? "↓" : "↑"

    readonly property string displaySpeedText: compactVertical
        ? speedText.replace(/\s+/g, "").replace(/\/s$/, "")
        : speedText

    spacing: compactVertical ? 0 : 3

    PlasmaComponents.Label {
        id: directionIcon
        visible: !lineRoot.compactVertical
        text: lineRoot.directionGlyph
        color: lineRoot.effectiveColor
        font.family: (lineRoot.fontFamily && lineRoot.fontFamily.length > 0)
            ? lineRoot.fontFamily
            : Kirigami.Theme.defaultFont.family
        font.pointSize: Math.max(6, lineRoot.fontSize)
        font.bold: true
        verticalAlignment: Text.AlignVCenter
        textFormat: Text.PlainText
        Layout.alignment: Qt.AlignVCenter
    }

    PlasmaComponents.Label {
        id: speedLabel
        text: lineRoot.displaySpeedText
        color: lineRoot.effectiveColor
        font.family: (lineRoot.fontFamily && lineRoot.fontFamily.length > 0)
            ? lineRoot.fontFamily
            : Kirigami.Theme.defaultFont.family
        font.pointSize: Math.max(6, lineRoot.fontSize)
        font.bold: lineRoot.fontBold
        font.italic: lineRoot.fontItalic
        font.features: ({ "tnum": 1 })
        fontSizeMode: lineRoot.compactVertical ? Text.HorizontalFit : Text.FixedSize
        minimumPointSize: 5
        horizontalAlignment: lineRoot.compactVertical ? Text.AlignHCenter : Text.AlignRight
        verticalAlignment: Text.AlignVCenter
        textFormat: Text.PlainText
        elide: Text.ElideNone
        clip: lineRoot.compactVertical
        Layout.fillWidth: true
        Layout.minimumWidth: lineRoot.compactVertical ? 0 : -1
        Layout.preferredWidth: lineRoot.compactVertical ? 0 : -1
        Layout.alignment: Qt.AlignVCenter
    }
}
