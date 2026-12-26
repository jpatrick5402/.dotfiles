#!/usr/bin/env python3
"""Reading light: DP-1 becomes a warm lamp, other monitors darken.

Toggle behavior: launching while running closes it. Click anywhere or
press Esc to close. Scroll / +/- adjusts lamp intensity.
"""
import json
import os
import signal
import subprocess
import sys

import gi

gi.require_version("Gtk", "3.0")
gi.require_version("Gdk", "3.0")
gi.require_version("GtkLayerShell", "0.1")
from gi.repository import Gdk, Gtk, GtkLayerShell  # noqa: E402

PIDFILE = "/tmp/reading-light.pid"
LAMP_MONITOR = "DP-1"
DARK_ALPHA = 0.88


def toggle_off_if_running():
    try:
        with open(PIDFILE) as f:
            pid = int(f.read().strip())
        os.kill(pid, signal.SIGTERM)
        return True
    except (FileNotFoundError, ValueError, ProcessLookupError, PermissionError):
        return False


def hypr_monitors():
    out = subprocess.check_output(["hyprctl", "monitors", "-j"], text=True)
    return {m["name"]: m for m in json.loads(out)}


class ReadingLight:
    def __init__(self):
        self.intensity = 1.0
        self.lamp_window = None
        self.windows = []
        display = Gdk.Display.get_default()
        hypr = hypr_monitors()
        # Match Gdk monitors to Hyprland names by geometry.
        by_geom = {}
        for name, m in hypr.items():
            w = m["width"] if m["transform"] % 2 == 0 else m["height"]
            h = m["height"] if m["transform"] % 2 == 0 else m["width"]
            by_geom[(m["x"], m["y"], w, h)] = name
        for i in range(display.get_n_monitors()):
            mon = display.get_monitor(i)
            g = mon.get_geometry()
            name = by_geom.get((g.x, g.y, g.width, g.height), f"monitor-{i}")
            self.make_window(mon, name)

    def make_window(self, monitor, name):
        win = Gtk.Window()
        win.set_app_paintable(True)
        GtkLayerShell.init_for_window(win)
        GtkLayerShell.set_layer(win, GtkLayerShell.Layer.OVERLAY)
        GtkLayerShell.set_monitor(win, monitor)
        for edge in (
            GtkLayerShell.Edge.LEFT,
            GtkLayerShell.Edge.RIGHT,
            GtkLayerShell.Edge.TOP,
            GtkLayerShell.Edge.BOTTOM,
        ):
            GtkLayerShell.set_anchor(win, edge, True)
        GtkLayerShell.set_exclusive_zone(win, -1)
        GtkLayerShell.set_keyboard_mode(win, GtkLayerShell.KeyboardMode.EXCLUSIVE)

        is_lamp = name == LAMP_MONITOR
        css = Gtk.CssProvider()
        if is_lamp:
            css.load_from_data(b"window { background-color: #fff1dc; }")
            self.lamp_window = win
            label = Gtk.Label(label="click or Esc to close  ·  scroll adjusts brightness")
            label.set_halign(Gtk.Align.CENTER)
            label.set_valign(Gtk.Align.END)
            label.set_margin_bottom(24)
            lcss = Gtk.CssProvider()
            lcss.load_from_data(
                b"label { color: rgba(90, 70, 40, 0.45); font-family: JetBrains Mono; font-size: 13px; }"
            )
            label.get_style_context().add_provider(
                lcss, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION
            )
            win.add(label)
        else:
            css.load_from_data(
                f"window {{ background-color: rgba(0, 0, 0, {DARK_ALPHA}); }}".encode()
            )
        win.get_style_context().add_provider(
            css, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION
        )

        win.add_events(
            Gdk.EventMask.BUTTON_PRESS_MASK
            | Gdk.EventMask.KEY_PRESS_MASK
            | Gdk.EventMask.SCROLL_MASK
        )
        win.connect("button-press-event", lambda *_: Gtk.main_quit())
        win.connect("key-press-event", self.on_key)
        win.connect("scroll-event", self.on_scroll)
        win.connect("destroy", lambda *_: Gtk.main_quit())
        win.show_all()
        self.windows.append(win)

    def set_intensity(self, value):
        self.intensity = max(0.15, min(1.0, value))
        if self.lamp_window:
            # Fade the warm panel toward black for a dimmer lamp.
            r, g, b = 255, 241, 220
            i = self.intensity
            css = Gtk.CssProvider()
            css.load_from_data(
                f"window {{ background-color: rgb({int(r*i)}, {int(g*i)}, {int(b*i)}); }}".encode()
            )
            self.lamp_window.get_style_context().add_provider(
                css, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION + 1
            )

    def on_key(self, _win, event):
        if event.keyval == Gdk.KEY_Escape:
            Gtk.main_quit()
        elif event.keyval in (Gdk.KEY_plus, Gdk.KEY_equal):
            self.set_intensity(self.intensity + 0.08)
        elif event.keyval == Gdk.KEY_minus:
            self.set_intensity(self.intensity - 0.08)
        return True

    def on_scroll(self, _win, event):
        if event.direction == Gdk.ScrollDirection.UP:
            self.set_intensity(self.intensity + 0.05)
        elif event.direction == Gdk.ScrollDirection.DOWN:
            self.set_intensity(self.intensity - 0.05)
        return True


def main():
    if "--toggle" in sys.argv and toggle_off_if_running():
        return
    with open(PIDFILE, "w") as f:
        f.write(str(os.getpid()))
    signal.signal(signal.SIGTERM, lambda *_: Gtk.main_quit())
    try:
        ReadingLight()
        Gtk.main()
    finally:
        try:
            os.unlink(PIDFILE)
        except FileNotFoundError:
            pass


if __name__ == "__main__":
    main()
