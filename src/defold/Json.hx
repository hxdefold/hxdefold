package defold;

/** *
 * Manipulation of JSON data strings.
**/
@:native("_G.json")
extern final class Json {
	@:native('null')
	static var nullValue(default, never):Dynamic;

	/**
	 * Decode JSON data into a Lua value.
	 * A Lua error is raised for syntax errors.
	 *
	 * @param json json data
	 * @param options table with decode options
	 * @return decoded json
	**/
	@:pure
	static function decode(json:String, ?options:JsonDecodingOptions):Dynamic;

	/**
	 * Encode a Lua value to a JSON string. A Lua error is raised for syntax errors.
	 *
	 * @param tbl Lua value to encode
	 * @param options table with encode options
	 * @return encoded json
	**/
	@:pure
	static function encode(tbl:Any, ?options:JsonEncodingOptions):String;
}

typedef JsonEncodingOptions = {
	/** Encode empty tables as JSON objects. Defaults to true. **/
	var ?encode_empty_table_as_object:Bool;
}

typedef JsonDecodingOptions = {
	/** Preserve JSON null as `Json.nullValue` instead of Lua nil. **/
	var ?decode_null_as_userdata:Bool;
}
