/*
 * SPDX-FileCopyrightText: 2022 Bruno Gonçalves <bigbruno@gmail.com> and Rafael Ruscher <rruscher@gmail.com>
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.kirigami as Kirigami
import org.kde.kwindowsystem

PlasmoidItem {
    id: root

    readonly property bool horizontal: Plasmoid.formFactor === PlasmaCore.Types.Horizontal

    function toggleDesktop() {
        KWindowSystem.showingDesktop = !KWindowSystem.showingDesktop;
    }

    // The panel moves a click on its end padding to the pixel just inside it, and
    // the strip must cover that pixel for the screen corner to work. With
    // big-colloided the padding reaches 12 px (thick margin 8 + smallSpacing 4)
    // while the layout ends 4 px from the edge, so the strip needs more than 8 px.
    readonly property int stripSize: 10

    preferredRepresentation: fullRepresentation

    fullRepresentation: MouseArea {
        id: mouseArea

        Layout.minimumWidth: root.stripSize
        Layout.minimumHeight: root.stripSize
        Layout.preferredWidth: root.stripSize
        Layout.preferredHeight: root.stripSize

        hoverEnabled: true
        activeFocusOnTab: true
        onClicked: root.toggleDesktop()
        Keys.onPressed: event => {
            switch (event.key) {
            case Qt.Key_Space:
            case Qt.Key_Enter:
            case Qt.Key_Return:
            case Qt.Key_Select:
                if (!event.isAutoRepeat) {
                    root.toggleDesktop();
                }
                event.accepted = true;
                break;
            }
        }

        Accessible.role: Accessible.Button
        Accessible.name: Plasmoid.title
        Accessible.onPressAction: root.toggleDesktop()

        Rectangle {
            color: mouseArea.activeFocus ? Kirigami.Theme.highlightColor : Kirigami.Theme.textColor
            width: root.horizontal ? 1 : parent.width
            height: root.horizontal ? parent.height : 1
            opacity: {
                if (mouseArea.activeFocus) {
                    return 1;
                }
                return mouseArea.containsMouse ? 0.6 : 0.3;
            }
        }
    }
}
