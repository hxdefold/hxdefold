package defold;

/** H.264 MP4 capture in desktop debug builds. **/
@:native("_G.recorder")
extern final class Recorder {
	/**
	 * Requests capture at the game window's native pixel size. An existing output file
	 * may be overwritten. A successful request is followed by `Started`, then `Stopped`
	 * or `Error`. Startup failures only report `Error`.
	 *
	 * Resizing the window finalizes capture. Deleting the script drops the callback
	 * while capture continues. Shutdown finalizes the file without invoking callbacks.
	**/
	static inline function start(options:RecorderOptions, callback:(RecorderEvent, RecorderResult) -> Void):RecorderRequest {
		var request = start_(options, (self, event, result) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(event, result);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
		return {accepted: request.accepted, error: request.error};
	}

	@:native('start') private static function start_(options:RecorderOptions,
		callback:(Any, RecorderEvent, RecorderResult) -> Void):RecorderResponse;

	/** Requests finalization after `Started`. The output is ready when the callback receives `Stopped`. **/
	static function stop():RecorderResponse;
}

typedef RecorderOptions = {
	/** Writable MP4 file path. **/
	var path:String;
	/** Frames per second from 1 to 60. Defaults to 30. **/
	var ?fps:Int;
	/** Capture application audio on supported macOS and Windows systems. Defaults to false. **/
	var ?audio:Bool;
}

@:native("_G.recorder")
extern enum abstract RecorderEvent(Int) {
	@:native('EVENT_STARTED') var Started;
	@:native('EVENT_STOPPED') var Stopped;
	@:native('EVENT_ERROR') var Error;
}

typedef RecorderResult = {
	var path:String;
	var width:Int;
	var height:Int;
	var fps:Int;
	var audio:Bool;
	var ?error:String;
}

typedef RecorderRequest = {
	var accepted:Null<Bool>;
	var error:Null<String>;
}

@:multiReturn extern final class RecorderResponse {
	var accepted:Null<Bool>;
	var error:Null<String>;
}
