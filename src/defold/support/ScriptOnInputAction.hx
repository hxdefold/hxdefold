package defold.support;

import defold.types.util.LuaArray;
import defold.types.Hash;

/** *
 * Type of the `action` argument of the `Script.onInput` method.
**/
@:forward
abstract ScriptOnInputAction(ScriptOnInputActionData) from ScriptOnInputActionData {
	public var screenX(get, never):Null<Float>;
	inline function get_screenX() return this.screen_x;

	public var screenY(get, never):Null<Float>;
	inline function get_screenY() return this.screen_y;

	public var screenDx(get, never):Null<Float>;
	inline function get_screenDx() return this.screen_dx;

	public var screenDy(get, never):Null<Float>;
	inline function get_screenDy() return this.screen_dy;

	public var gamepadName(get, never):Null<String>;
	inline function get_gamepadName() return this.gamepad_name;

	public var gamepadUnknown(get, never):Null<Bool>;
	inline function get_gamepadUnknown() return this.gamepad_unknown;

	public var gamepadGuid(get, never):Null<String>;
	inline function get_gamepadGuid() return this.gamepad_guid;

	public var gamepadGuidInfo(get, never):Null<ScriptOnInputGamepadGuidInfo>;
	inline function get_gamepadGuidInfo() return this.gamepad_guid_info;
}

typedef ScriptOnInputActionData = {
	/**
	 * Hash of `keyboard`, `text`, `mouse`, `touch`, `gamepad` or `accelerometer`.
	 * Mouse clicks simulated by touch report `touch`, including the first press.
	**/
	var source:Hash;

	/**
	 * The amount of input given by the user.
	 * This is usually 1 for buttons and 0-1 for analogue inputs.
	 * This is not present for mouse movement.
	**/
	var ?value:Float;

	/**
	 * If the input was pressed this frame.
	 * This is not present for mouse movement.
	**/
	var ?pressed:Bool;

	/**
	 * If the input was released this frame.
	 * This is not present for mouse movement.
	**/
	var ?released:Bool;

	/**
	 * If the input was repeated this frame.
	 * This is similar to how a key on a keyboard is repeated when you hold it down.
	 * This is not present for mouse movement.
	**/
	var ?repeated:Bool;

	/**
	 * The x value of a pointer device, if present.
	**/
	var ?x:Float;

	/**
	 * The y value of a pointer device, if present.
	**/
	var ?y:Float;

	/**
	 * The screen space x value of a pointer device, if present.
	**/
	var ?screen_x:Float;

	/**
	 * The screen space y value of a pointer device, if present.
	**/
	var ?screen_y:Float;

	/**
	 * The change in x value of a pointer device, if present.
	**/
	var ?dx:Float;

	/**
	 * The change in y value of a pointer device, if present.
	**/
	var ?dy:Float;

	/**
	 * The change in screen space x value of a pointer device, if present.
	**/
	var ?screen_dx:Float;

	/**
	 * The change in screen space y value of a pointer device, if present.
	**/
	var ?screen_dy:Float;

	/**
	 * List of touch input, one element per finger, if present.
	**/
	var ?touch:LuaArray<ScriptOnInputActionTouch>;

	/**
	 * The index of the gamepad device that provided the input.
	**/
	var ?gamepad:Int;

	/** Raw gamepad input. **/
	var ?gamepad_axis:LuaArray<Float>;
	var ?gamepad_buttons:LuaArray<Int>;
	var ?gamepad_hats:LuaArray<Int>;

	/** Text input, when present. **/
	var ?text:String;

	/** Accelerometer readings. Enable accelerometer input in game.project to receive them. **/
	var ?acc_x:Float;
	var ?acc_y:Float;
	var ?acc_z:Float;

	/**
	 * The name of the gamepad that was connected, with surrounding whitespace removed.
	 * Available on the `gamepad_connected` input event.
	**/
	var ?gamepad_name:String;

	/**
	 * Indicates that the connected gamepad is unidentified and will only generate raw input.
	 * Available on the `gamepad_connected` input event.
	**/
	var ?gamepad_unknown:Bool;

	/** The 32-character GUID reported on `gamepad_connected`. **/
	var ?gamepad_guid:String;

	/** Device identification details reported on `gamepad_connected`. **/
	var ?gamepad_guid_info:ScriptOnInputGamepadGuidInfo;
}

typedef ScriptOnInputGamepadGuidInfo = {
	var vendor:Int;
	var product:Int;
	var bus:Int;
	var crc:Int;
	var version:Int;
}

/** *
 * Type of the `ScriptOnInputAction.touch` field.
**/
@:forward
abstract ScriptOnInputActionTouch(ScriptOnInputActionTouchData) from ScriptOnInputActionTouchData {
	public var tapCount(get, never):Int;
	inline function get_tapCount() return this.tap_count;

	public var screenX(get, never):Float;
	inline function get_screenX() return this.screen_x;

	public var screenY(get, never):Float;
	inline function get_screenY() return this.screen_y;

	public var screenDx(get, never):Float;
	inline function get_screenDx() return this.screen_dx;

	public var screenDy(get, never):Float;
	inline function get_screenDy() return this.screen_dy;
}

typedef ScriptOnInputActionTouchData = {
	/**
	 * A number identifying the touch input during its duration.
	**/
	var id:Int;

	/**
	 * True if the finger was pressed this frame.
	**/
	var pressed:Bool;

	/**
	 * True if the finger was released this frame.
	**/
	var released:Bool;

	/**
	 * Number of taps, one for single, two for double-tap, etc.
	**/
	var tap_count:Int;

	/**
	 * The x touch location.
	**/
	var x:Float;

	/**
	 * The y touch location.
	**/
	var y:Float;

	/**
	 * The screen space x value of a touch.
	**/
	var screen_x:Float;

	/**
	 * The screen space y value of a touch.
	**/
	var screen_y:Float;

	/**
	 * Horizontal movement since the previous input read.
	**/
	var dx:Float;

	/**
	 * Vertical movement since the previous input read.
	**/
	var dy:Float;

	/**
	 * The change in screen space x value of a touch.
	**/
	var screen_dx:Float;

	/**
	 * The change in screen space y value of a touch.
	**/
	var screen_dy:Float;

}
