package defold;

import defold.types.util.LuaArray;

/** *
 * Functions and constants to access the window, window event listeners
 * and screen dimming.
**/
@:native("_G.window")
extern final class Window {
	/** Logical display density in dots per inch, used for scaling UI elements. **/
	@:native('get_display_density')
	static function getDisplayDensity():Float;

	/** Display density divided by the supplied positive reference DPI. **/
	@:native('get_display_density_scale')
	static function getDisplayDensityScale(referenceDpi:Float):Float;

	/**
	 * Returns camera cutouts and Dynamic Island regions in window pixels, measured
	 * from the bottom left. Supported on iOS 27.1+ and Android 9+.
	 * Other platforms return an empty list. Query again after `WindowEvent.Resized`.
	**/
	@:native('get_reserved_areas')
	static function getReservedAreas():LuaArray<WindowReservedArea>;

	/**
	 * Returns the safe rectangle and its insets relative to the window edges.
	 * On platforms without a safe area the rectangle covers the window and all insets are zero.
	**/
	@:native('get_safe_area')
	static function getSafeArea():WindowSafeArea;

	/**
	 * This returns the content scale of the current display.
	 *
	 * @return The display scale
	**/
	@:pure
	@:native('get_display_scale')
	static function getDisplayScale():Float;

	/**
	 * Returns the current dimming mode set on a mobile device.
	 *
	 * The dimming mode specifies whether or not a mobile device should dim the screen after a period without user interaction.
	 *
	 * On platforms that does not support dimming, `DIMMING_UNKNOWN` is always returned.
	 *
	 * @return The mode for screen dimming
	**/
	@:pure
	@:native('get_dim_mode')
	static function getDimMode():WindowDimmingMode;

	/**
	 * This returns the current window size (width and height).
	 *
	 * @return The size of the window.
	**/
	@:pure
	@:native('get_size')
	static function getSize():WindowSize;

	/**
	 * Sets the window size. Works on desktop platforms only.
	 *
	 * @param width Width of window
	 * @param height Height of window
	**/
	@:native('set_size')
	static function setSize(width:Int, height:Int):Void;

	/**
	 * Sets the dimming mode on a mobile device.
	 *
	 * The dimming mode specifies whether or not a mobile device should dim the screen after a period without user interaction.
	 * The dimming mode will only affect the mobile device while the game is in focus on the device, but not when the game is running in the background.
	 *
	 * This function has no effect on platforms that does not support dimming.
	 *
	 * @param mode The mode for screen dimming
	**/
	@:native('set_dim_mode')
	static function setDimMode(mode:WindowDimmingMode):Void;

	/**
	 * Sets a window event listener.
	 *
	 * @param callback A callback which receives info about window events. Can be null.
	**/
	static inline function setListener(callback:(event:WindowEvent, data:WindowEventData) -> Void):Void {
		// 1. hide the real callback parameter which expects a function with a "self" argument
		// 2. ensure that the global self reference is present for the callback
		setListener_(callback == null ? null : (self, event, data) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(event, data);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
	}

	@:native('set_listener') private static function setListener_(callback:(Any, WindowEvent, WindowEventData) -> Void):Void;

	/**
	 * Set the locking state for current mouse cursor on a PC platform.
	 * This function locks or unlocks the mouse cursor to the center point of the window.
	 * While the cursor is locked, mouse position updates will still be sent to the scripts as usual.
	 *
	 * @param flag The lock state for the mouse cursor
	**/
	@:native('set_mouse_lock')
	static function setMouseLock(flag:Bool):Void;

	/**
	 * This returns the current lock state of the mouse cursor.
	 *
	 * @return The lock state
	**/
	@:pure
	@:native('get_mouse_lock')
	static function getMouseLock():Bool;

	/**
	 * Sets the window position.
	 *
	 * @param x Horizontal position of window
	 * @param y Vertical position of window
	**/
	@:native('set_position')
	static function setPosition(x:Int, y:Int):Void;

	/**
	 * Sets the window title. Works on desktop platforms.
	 *
	 * @param title The window title (UTF-8)
	**/
	@:native('set_title')
	static function setTitle(title:String):Void;
}

/** *
 * Dimming mode is used to control whether or not a mobile device
 * should dim the screen after a period without user interaction.
**/
@:native("_G.window")
extern enum abstract WindowDimmingMode({}) {
	/**
	 * Dimming off
	**/
	@:native('DIMMING_OFF')
	var Off;

	/**
	 * Dimming on
	**/
	@:native('DIMMING_ON')
	var On;

	/**
	 * This mode indicates that the dim mode can't be determined,
	 * or that the platform doesn't support dimming.
	**/
	@:native('DIMMING_UNKNOWN')
	var Unknown;
}

/** *
 * Window events, used in `Window.set_listener` callbacks.
**/
@:native("_G.window")
extern enum abstract WindowEvent({}) {
	/**
	 * Deiconified window event.
	 *
	 * This event is sent to a window event listener when the game window or app screen
	 * is restored after being iconified.
	**/
	@:native('WINDOW_EVENT_DEICONIFIED')
	var Deiconified;

	/**
	 * Iconify window event.
	 *
	 * This event is sent to a window event listener when the game window or app screen
	 * is iconified (reduced to an application icon in a toolbar, application tray or similar).
	**/
	@:native('WINDOW_EVENT_ICONIFIED')
	var Iconified;

	/**
	 * Focus gained window event.
	 *
	 * This event is sent to a window event listener when the game window or app screen has
	 * gained focus.
	 * This event is also sent at game startup and the engine gives focus to the game.
	**/
	@:native('WINDOW_EVENT_FOCUS_GAINED')
	var FocusGained;

	/**
	 * Focus lost window event.
	 *
	 * This event is sent to a window event listener when the game window or app screen has lost focus.
	**/
	@:native('WINDOW_EVENT_FOCUS_LOST')
	var FocusLost;

	/**
	 * Resized window event.
	 *
	 * This event is sent to a window event listener when the game window or app screen is resized.
	 * The event includes the window size. On iOS it also follows orientation changes.
	 * Once reserved areas have been queried, changes to them also trigger this event.
	**/
	@:native('WINDOW_EVENT_RESIZED')
	var Resized;
}

typedef WindowReservedArea = {
	var x:Int;
	var y:Int;
	var width:Int;
	var height:Int;
}

typedef WindowSafeArea = {
	var x:Int;
	var y:Int;
	var width:Int;
	var height:Int;
	var inset_left:Int;
	var inset_top:Int;
	var inset_right:Int;
	var inset_bottom:Int;
}

/** *
 * Window event data, used in `Window.set_listener` callbacks.
**/
typedef WindowEventData = {
	/**
	 * The width of a resize event. null otherwise.
	**/
	var ?width:Int;

	/**
	 * The height of a resize event. null otherwise.
	**/
	var ?height:Int;
}

/** *
 * Window size data, returned from `Window.get_size()`.
**/
@:multiReturn extern final class WindowSize {
	/**
	 * The window width.
	**/
	var width:Int;

	/**
	 * The window height.
	**/
	var height:Int;
}
