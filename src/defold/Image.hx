package defold;

import defold.types.BufferData;

/** *
 * Functions for creating image objects.
**/
@:native("_G.image")
extern final class Image {
	/**
	 * Load image (PNG or JPEG) from buffer.
	 *
	 * @param buffer image data buffer
	 * @param options an optional table containing parameters for loading the image.
	 * @return object with the following fields: width, height, type and buffer (raw data). nil is returned if loading fails.
	**/
	static function load(buffer:String, ?options:ImageLoadOptions):Null<ImageLoadResult>;

	/**
	 * Load image (PNG or JPEG) into a Defold buffer object.
	 *
	 * @param buffer image data buffer
	 * @param options an optional table containing parameters for loading the image.
	 * @return object with the following fields: width, height, type and buffer (raw data). nil is returned if loading fails.
	**/
	static function load_buffer(buffer:String, ?options:ImageLoadOptions):Null<ImageBufferLoadResult>;

	/** Reads the dimensions and block size of an ASTC file. Invalid data raises a Lua error. **/
	@:native('get_astc_header')
	static function getAstcHeader(buffer:String):AstcHeader;
}

typedef ImageLoadOptions = {
	/** True if alpha should be premultiplied into the color components. Defaults to `false`. **/
	var ?premultiply_alpha:Bool;

	/** True if the image contents should be flipped vertically. Defaults to `false`. **/
	var ?flip_vertically:Bool;
}

/** *
 * Return type of the `Image.load` method.
**/
typedef ImageLoadResult = {
	var width:Int;
	var height:Int;
	var type:ImageType;
	var buffer:BufferData;
}

typedef ImageBufferLoadResult = {
	var width:Int;
	var height:Int;
	var type:ImageType;
	var buffer:defold.types.Buffer;
}

typedef AstcHeader = {
	var width:Int;
	var height:Int;
	var depth:Int;
	var block_size_x:Int;
	var block_size_y:Int;
	var block_size_z:Int;
}

/** *
 * Image type, used in `ImageLoadResult.type`.
**/
@:native("_G.image")
extern enum abstract ImageType(String) {
	@:native('TYPE_RGB')
	var Rgb;
	@:native('TYPE_RGBA')
	var Rgba;
	@:native('TYPE_LUMINANCE')
	var Luminance;
	@:native('TYPE_LUMINANCE_ALPHA')
	var LuminanceAlpha;
}
