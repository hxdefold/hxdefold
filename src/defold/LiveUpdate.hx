package defold;

import defold.types.util.LuaArray;
import haxe.extern.EitherType;
import defold.types.Hash;
import defold.types.HashOrString;

typedef LiveUpdateMount = {
	var name:Hash;
	var uri:String;
	var priority:Int;
}

/** *
 * Functions and constants to access live update.
**/
@:native("_G.liveupdate")
extern final class LiveUpdate {
	/** Returns whether the build contains excluded resources. **/
	@:pure
	@:native('is_built_with_excluded_files')
	static function isBuiltWithExcludedFiles():Bool;

	/**
	 * Returns current mounts, including the base archive. Mount names are hashes.
	 *
	 * @return array of mounts
	**/
	@:native('get_mounts')
	static function getMounts():LuaArray<LiveUpdateMount>;

	/**
	 * Adds a resource mount to the resource system. Mounts must be added again when the game starts.
	 * After the mount succeeded, the resources are available to load. (i.e. no reboot required)
	 *
	 * @param name unique name of the mount
	 * @param uri the uri of the mount, including the scheme. Use `zip:` for an archive or `file:` for a directory. On Android, use `zip:/android_asset/myassets.zip` to mount a bundled archive.
	 * @param priority priority of mount. Larger priority takes precedence
	 * @param callback called with the mount name hash, URI and result after the asynchronous request completes
	 * @return the result of the request
	**/
	static inline function addMount(name:HashOrString, uri:String, priority:Int,
			callback:EitherType<() -> Void, (Hash, String, Int) -> Void>):Int {
		var onComplete:(Hash, String, Int) -> Void = cast callback;
		return addMount_(name, uri, priority, (self, name, uri, result) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			onComplete(name, uri, result);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
	}

	@:native('add_mount') private static function addMount_(name:HashOrString, uri:String, priority:Int,
		callback:(Any, Hash, String, Int) -> Void):Int;

	/**
	 * Remove a mount the resource system. Removing a mount does not affect any loaded resources.
	 *
	 * @param name unique name of the mount
	 * @return the result of the call
	**/
	@:native('remove_mount')
	static function removeMount(name:HashOrString):Int;
}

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
