package defold;

import defold.types.Hash;
import defold.types.HashOrString;
import defold.types.util.LuaArray;

/** *
 * Functions to manipulate font resources at runtime.
 * These map to the global "font" Lua module.
**/
@:native("_G.font")
extern final class Font {
	/**
	 * Replaces the render properties and effects of a named rich-text style.
	 * Supply opening tags only. Existing decorations such as the default link underline
	 * are retained. The built-in link styles are `link`, `link:hover` and `link:active`.
	**/
	@:native('set_style')
	static function setStyle(fontc:HashOrString, name:String, style:String):Void;

	/**
	 * Associates a .ttf or .otf resource with a .fontc resource and increases its reference count.
	 * Color emoji rendering requires a dynamic vector font, full text layout and the vector material.
	**/
	@:native('add_font')
	static function addFont(fontc:HashOrString, ttf:HashOrString):Void;

	/** Detaches a .ttf or .otf resource from a .fontc resource and decreases its reference count. **/
	@:native('remove_font')
	static function removeFont(fontc:HashOrString, ttf:HashOrString):Void;

	/** Returns the font resource path hash and its associated font files. **/
	@:native('get_info')
	static function getInfo(fontc:HashOrString):FontInfo;

	/**
	 * Asynchronously shapes the text and prepares its glyphs in the font cache.
	 * Enable `font.runtime_generation` in game.project and Font Layout in the app manifest.
	 *
	 * @param fontc path to the .fontc resource
	 * @param text sample text to render
	 * @param callback called with the request id, success flag and optional error message
	 * @return the asynchronous request id
	**/
	static inline function prewarmText(fontc:HashOrString, text:String, ?callback:(FontRequestId, Bool, Null<String>) -> Void):FontRequestId {
		return prewarmText_(fontc, text, callback == null ? null : (self, request_id, result, errstring) -> {
			untyped __lua__("_G._hxdefold_self_ = {0}", self);
			callback(request_id, result, errstring);
			untyped __lua__("_G._hxdefold_self_ = nil");
		});
	}

	@:native('prewarm_text') private static function prewarmText_(fontc:HashOrString, text:String,
		?callback:(Any, FontRequestId, Bool, Null<String>) -> Void):FontRequestId;
}

/** A link or sprite in a rich-text layout. Coordinates locate the lower-left corner
 * relative to the label or node pivot before scale and rotation. Offsets and lengths count UTF-32 code points.
**/
typedef TextLayoutObject = {
	var type:String;
	var id:Hash;
	/** Zero-based offset. **/
	var text_offset:Int;
	var text_length:Int;
	var x:Float;
	var y:Float;
	var width:Float;
	var height:Float;
	var attributes:lua.Table<String, String>;
}

typedef FontInfo = {
	var path:Hash;
	var fonts:LuaArray<FontFileInfo>;
}

typedef FontFileInfo = {
	var path:String;
	var path_hash:Hash;
}

/** The ID for an asynchronous font prewarming request. **/
extern abstract FontRequestId(Int) {}
