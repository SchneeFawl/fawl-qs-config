pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    // Colors for overall bar
    property string bar_bg: '#1c1c2c';
    // c = colour
    property string bar_c1: '#d8dff7';
    property string bar_c2: '#bac9e4';
    property string bar_c3: '#a6e3a1';
    property string bar_c4: '#cba6f7';
    property string bar_c5: '#f9e2af';
    property string bar_c6: '#89dceb';
    property string bar_c7: '#f38ba8';

    // colors for pill
    property string pill_bg: '#313244'  // common pill color
    property string dot_inactive: '#45475a'  // inactive workspace
    

}