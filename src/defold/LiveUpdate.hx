package defold;

import defold.types.util.LuaArray;
import haxe.extern.EitherType;

typedef LiveUpdateMount = {
	var name:String;
	var uri:String;
	var priority:Int;
}

/** *
 * Functions and constants to access live update.
**/
@:native("_G.liveupdate")
extern final class LiveUpdate {
	/**
	 * Return a reference to the Manifest that is currently loaded.
	 *
	 * @return reference to the Manifest that is currently loaded
	**/
	@:native('get_current_manifest')
	@:deprecated("Use LiveUpdate.addMount for archive-based Live Update.")
	static function getCurrentManifest():LiveUpdateManifestReference;

	/**
	 * Stores a manifest on the device after checking its supported engine versions.
	 * The legacy pipeline no longer verifies signatures.
	 *
	 * @param manifest_buffer the binary data that represents the manifest
	 * @param callback the callback function executed once the engine has attempted to store the manifest.
	**/
	@:deprecated("Use LiveUpdate.addMount for archive-based Live Update.")
	static inline function storeManifest(manifest_buffer:String, callback:(status:LiveUpdateStatus) -> Void):Void {
		// 1. hide the real callback parameter which expects a function with a "self" argument
		// 2. ensure that the global self reference is present for the callback
		storeManifest_(manifest_buffer, (self, status) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(status);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
	}

	@:native('store_manifest') private static function storeManifest_(manifest_buffer:String, callback:(self:Any, status:LiveUpdateStatus) -> Void):Void;

	/**
	 * Stores a zip file and uses it for live update content. The path is renamed and stored in the (internal) live update location.
	 *
	 * @param path the path to the original file on disc
	 * @param callback the callback receiving the archive path and success flag after storage completes
	 * @param options optional table with extra parameters
	**/
	@:deprecated("Use LiveUpdate.addMount for archive-based Live Update.")
	static inline function storeArchive(path:String, callback:(path:String, success:Bool) -> Void, ?options:LiveUpdateStoreArchiveOptions):Void {
		// 1. hide the real callback parameter which expects a function with a "self" argument
		// 2. ensure that the global self reference is present for the callback
		storeArchive_(path, (self, path, success) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(path, success);
			untyped __lua__('_G._hxdefold_self_ = nil');
		}, options);
	}

	@:native('store_archive') private static function storeArchive_(path:String, callback:(self:Any, path:String, success:Bool) -> Void,
		?options:LiveUpdateStoreArchiveOptions):Void;

	/**
	 * Is any liveupdate data mounted and currently in use? This can be used to determine if a new manifest or zip file should be downloaded.
	 *
	 * @return true if a liveupdate archive (any format) has been loaded
	**/
	@:pure
	@:native('is_using_liveupdate_data')
	@:deprecated("Use LiveUpdate.addMount for archive-based Live Update.")
	static function isUsingLiveupdateData():Bool;

	/**
	 * Returns if the application was built with excluded files option enabled.
	 *
	 * This can be used to decide if liveupdate content should be downloaded
	 * or if it's expected to be part of the bundle.
	 *
	 * @return true if the application bundle was built with excluded files
	**/
	@:pure
	@:native('is_built_with_excluded_files')
	static function isBuiltWithExcludedFiles():Bool;

	/**
	 * Add a resource to the data archive and runtime index.
	 *
	 * The legacy resource workflow requires the resource entry in the bundled manifest.
	 *
	 * @param manifestReference Legacy manifest identifier, ignored by the engine.
	 * @param data The resource data that should be stored.
	 * @param hexdigest The expected hash for the resource, retrieved through collectionproxy.missing_resources.
	 * @param callback  The callback function that is executed once the engine has been attempted to store
	 * the resource. Arguments:
	 	* `self` The current object.
	 	* `hexdigest` The hexdigest of the resource.
	 	* `status` Whether or not the resource was successfully stored.
	**/
	@:deprecated("Use LiveUpdate.addMount for archive-based Live Update.")
	static inline function storeResource(manifestReference:LiveUpdateManifestReference, data:String, hexdigest:String,
			callback:(hexdigest:String, status:Bool) -> Void):Void {
		// 1. hide the real callback parameter which expects a function with a "self" argument
		// 2. ensure that the global self reference is present for the callback
		storeResource_(manifestReference, data, hexdigest, (self, hexdigest, status) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(hexdigest, status);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
	}

	@:native('store_resource') private static function storeResource_(manifestReference:LiveUpdateManifestReference, data:String, hexdigest:String,
		callback:(Any, String, Bool) -> Void):Void;

	/**
	 * Get an array of the current mounts This can be used to determine if a new mount is needed or not.
	 *
	 * @return array of mounts
	**/
	@:native('get_mounts')
	static function getMounts():LuaArray<LiveUpdateMount>;

	/**
	 * Adds a resource mount to the resource system. The mounts are persisted between sessions.
	 * After the mount succeeded, the resources are available to load. (i.e. no reboot required)
	 *
	 * @param name unique name of the mount
	 * @param uri the uri of the mount, including the scheme. On Android, use `zip:/android_asset/myassets.zip` to mount a bundled archive.
	 * @param priority priority of mount. Larger priority takes precedence
	 * @param callback called with the mount name, URI and result after the asynchronous request completes
	 * @return the result of the request
	**/
	static inline function addMount(name:String, uri:String, priority:Int,
			callback:EitherType<() -> Void, (String, String, Int) -> Void>):Int {
		var onComplete:(String, String, Int) -> Void = cast callback;
		return addMount_(name, uri, priority, (self, name, uri, result) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			onComplete(name, uri, result);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
	}

	@:native('add_mount') private static function addMount_(name:String, uri:String, priority:Int,
		callback:(Any, String, String, Int) -> Void):Int;

	/**
	 * Remove a mount the resource system. The remaining mounts are persisted between sessions. Removing a mount does not affect any loaded resources.
	 *
	 * @param name unique name of the mount
	 * @return the result of the call
	**/
	@:native('remove_mount')
	static function removeMount(name:String):Int;
}

/** *
 * Resource manifest reference used by the `LiveUpdate` module.
**/
extern abstract LiveUpdateManifestReference(Int) {}

@:native("_G.liveupdate")
extern enum abstract LiveUpdateStatus({}) {
	/**
	 * Mismatch between expected bundled resources and actual bundled resources.
	 * The manifest expects a resource to be in the bundle, but it was not found in the bundle.
	 * This is typically the case when a non-excluded resource was modified between publishing the bundle and publishing the manifest.
	**/
	@:native('LIVEUPDATE_BUNDLED_RESOURCE_MISMATCH')
	var BundledResourceMismatch;

	/**
	 * Mismatch between running engine version and engine versions supported by manifest.
	**/
	@:native('LIVEUPDATE_ENGINE_VERSION_MISMATCH')
	var EngineVersionMismatch;

	/**
	 * Failed to parse manifest data buffer. The manifest was probably produced by a different engine version.
	**/
	@:native('LIVEUPDATE_FORMAT_ERROR')
	var FormatError;

	/**
	 * The handled resource is invalid.
	**/
	@:native('LIVEUPDATE_INVALID_RESOURCE')
	var InvalidResource;

	@:native('LIVEUPDATE_OK')
	var Ok;

	@:native('LIVEUPDATE_INVALID_HEADER') var InvalidHeader;
	@:native('LIVEUPDATE_MEM_ERROR') var MemError;
	@:native('LIVEUPDATE_IO_ERROR') var IoError;
	@:native('LIVEUPDATE_INVAL') var Inval;
	@:native('LIVEUPDATE_NOT_INITIALIZED') var NotInitialized;
	@:native('LIVEUPDATE_UNKNOWN') var Unknown;

	/**
	 * Mismatch between scheme used to load resources.
	 * Resources are loaded with a different scheme than from manifest, for example over HTTP or directly from file.
	 * This is typically the case when running the game directly from the editor instead of from a bundle.
	**/
	@:native('LIVEUPDATE_SCHEME_MISMATCH')
	var SchemeMismatch;

	/**
	 * Mismatch between manifest expected signature and actual signature.
	**/
	@:native('LIVEUPDATE_SIGNATURE_MISMATCH')
	var SignatureMismatch;

	/**
	 * Mismatch between manifest expected version and actual version.
	**/
	@:native('LIVEUPDATE_VERSION_MISMATCH')
	var VersionMismatch;
}

/** *
 * Options used by the `LiveUpdate.storeArchive` method.
**/
typedef LiveUpdateStoreArchiveOptions = {
	/**
	 * Check the archive for engine version compatibility. Defaults to `true`.
	**/
	var ?verify:Bool;
}
