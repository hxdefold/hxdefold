package defold;

import defold.types.*;
import defold.Go.GoPlayback;
import defold.types.util.LuaArray;

/** *
 * Functions and messages for interacting with model components.
 *
 * See `ModelProperties` for related properties.
 * See `ModelMessages` for related messages.
**/
@:native("_G.model")
extern final class Model {
	/**
	 * Creates an immutable skeletal animation layer reusable across models.
	 * The base pose is evaluated first, then layers in increasing order.
	 * Each model maintains its own playback and crossfades.
	**/
	@:native('animation_layer')
	static function animationLayer(name:HashOrString, options:ModelAnimationLayerOptions):ModelAnimationLayer;

	/**
	 * Invalidates the handle. Existing animations retain the layer and continue playing.
	 * Cancel a layer before destroying its handle to remove its contribution immediately.
	**/
	@:native('destroy_animation_layer')
	static function destroyAnimationLayer(layer:ModelAnimationLayer):Void;

	/** Returns the current weights of the first mesh with morph targets, or an empty list. **/
	@:native('get_blend_weights')
	static function getBlendWeights(url:HashOrStringOrUrl):LuaArray<Float>;

	/**
	 * Overrides morph target weights on every mesh after animation each frame.
	 * Extra weights are ignored and missing weights default to zero.
	 * Omit the list or pass null to clear the override.
	**/
	@:native('set_blend_weights')
	static function setBlendWeights(url:HashOrStringOrUrl, ?weights:LuaArray<Float>):Void;

	/**
	 * Cancels all playback and freezes the base pose. With a layer, only that layer is removed.
	 *
	 * @param url the model for which to cancel the animation
	**/
	static function cancel(url:HashOrStringOrUrl, ?options:ModelCancelOptions):Void;

	/**
	 * Retrieve the game object corresponding to a model skeleton bone.
	 *
	 * The returned game object can be used for parenting and transform queries.
	 * This function has complexity O(n), where n is the number of bones in the model skeleton.
	 * Game objects corresponding to a model skeleton bone can not be individually deleted.
	 * Only available from .script files.
	 *
	 * @param url the model to query
	 * @param boneId id of the corresponding bone
	 * @return id of the game object
	**/
	@:pure
	@:native('get_go')
	static function getGo(url:UrlOrString, boneId:HashOrString):Hash;

	/**
	 * Play an animation on a model.
	 * Once-only playback sends `model_animation_done` unless a callback is supplied.
	 * Cancelling the animation suppresses completion. A completed animation retains its final pose.
	 * A layer replaces only its own playback. Base playback and other layers continue independently.
	 *
	 * @param url the model for which to play the animation
	 * @param animId id of the animation to play
	 * @param playback playback mode of the animation
	 * @param playProperties optional table with properties
	 * @param completeFunction optional callback receiving the animation completion data
	**/
	static inline function playAnim(url:HashOrStringOrUrl, animId:HashOrString, playback:GoPlayback,
			?playProperties:ModelPlayAnimProperties, ?completeFunction:ModelMessageModelAnimationDone -> Void):Void {
		playAnim_(url, animId, playback, playProperties, completeFunction == null ? null : (self, messageId, message) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			completeFunction(message);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
	}

	@:native('play_anim') private static function playAnim_(url:HashOrStringOrUrl, animId:HashOrString, playback:GoPlayback,
		?playProperties:ModelPlayAnimProperties, ?completeFunction:(Any, Hash, ModelMessageModelAnimationDone) -> Void):Void;

	/**
	 * Reset a shader constant for a model.
	 *
	 * The constant must be defined in the material assigned to the model.
	 * Resetting a constant through this function implies that the value defined in the material will be used.
	 * Which model to reset a constant for is identified by the URL.
	 *
	 * @param url the model that should have a constant reset
	 * @param name of the constant
	**/
	@:native('reset_constant')
	static function resetConstant(url:HashOrStringOrUrl, name:HashOrString):Void;

	/**
	 * Enable or disable visibility of a mesh.
	 *
	 * @param url the model
	 * @param meshId the id of the mesh
	 * @param enabled `true` if the mesh should be visible, `false` if it should be hidden
	**/
	@:native('set_mesh_enabled')
	static function setMeshEnabled(url:HashOrStringOrUrl, meshId:HashOrStringOrUrl, enabled:Bool):Void;

	/**
	 * Get the enabled state of a mesh
	 *
	 * @param url the model
	 * @param meshId the id of the mesh
	 * @return `true` true if the mesh is visible, false otherwise
	**/
	@:native('get_mesh_enabled')
	static function getMeshEnabled(url:HashOrStringOrUrl, meshId:HashOrStringOrUrl):Bool;

	/**
	 * Get the axis-aligned bounding box (AABB) for the entire model in local space.
	 *
	 * @param url the model component
	 * @return AABB information with min and max as Vector3
	**/
	@:pure
	@:native('get_aabb')
	static function getAabb(url:HashOrStringOrUrl):ModelAabb;

	/**
	 * Get the axis-aligned bounding boxes (AABB) for all meshes in the model, in local space.
	 *
	 * Returns a table mapping mesh id (hash) to AABB information.
	 *
	 * @param url the model component
	 * @return table mapping mesh id hash -> AABB
	**/
	@:pure
	@:native('get_mesh_aabb')
	static function getMeshAabb(url:HashOrStringOrUrl):lua.Table<Hash, ModelAabb>;
}

extern abstract ModelAnimationLayer(Int) {}

typedef ModelAnimationLayerOptions = {
	/** Positive evaluation order, unique among the layers active on a model. **/
	var order:Int;
	/** Blend weight from 0 to 1. Defaults to 1. **/
	var ?weight:Float;
	/** Restrict this layer to the listed bones and their descendants. **/
	var ?bones:LuaArray<HashOrString>;
}

typedef ModelCancelOptions = {
	var ?layer:ModelAnimationLayer;
}

/** *
 * Data for the `play_properties` argument of the `Model.play_anim` method.
**/
typedef ModelPlayAnimProperties = {
	/** Optional skeletal animation layer. Omit for base playback. **/
	var ?layer:ModelAnimationLayer;

	/**
	 * Duration of a crossfade on the selected layer, or its initial fade-in.
	**/
	var ?blend_duration:Float;

	/**
	 * The normalized initial value of the animation cursor when the animation starts playing.
	**/
	var ?offset:Float;

	/**
	 * The rate with which the animation will be played.
	 * Must be positive.
	**/
	var ?playback_rate:Float;
}

/** *
 * Messages related to the `Model` module.
**/
@:publicFields
class ModelMessages {
	/**
	 * Reports the completion of a Model animation.
	 *
	 * This message is sent when a Model animation has finished playing back to the script
	 * that started the animation.
	 *
	 * No message is sent if a completion callback function was supplied
	 * when the animation was started. No message is sent if the animation is cancelled with
	 * `Model.cancel`. This message is sent only for animations that play with
	 * the following playback modes:
	 *
	 	* `GoPlayback.PLAYBACK_ONCE_FORWARD`
	 	* `GoPlayback.PLAYBACK_ONCE_BACKWARD`
	 	* `GoPlayback.PLAYBACK_ONCE_PINGPONG`
	**/
	static var model_animation_done(default, never) = new Message<ModelMessageModelAnimationDone>("model_animation_done");
}

/** *
 * Data for the `ModelMessages.model_animation_done` message.
**/
typedef ModelMessageModelAnimationDone = {
	/** Layer name hash, omitted for base playback. **/
	var ?layer:Hash;

	/**
	 * The id of the completed animation.
	**/
	var animation_id:Hash;

	/**
	 * The playback mode of the completed animation.
	**/
	var playback:GoPlayback;
}

/** *
 * Properties related to the `Model` module.
 * Use `{key: layerName}` with `Go.get` to select a layer for animation, cursor or playback rate.
 * The same selector works with `Go.set` for cursor and playback rate. Omit it for base playback.
 *
 * Custom vertex attributes can also be accessed by name with `Go.get`, `Go.set`
 * and `Go.animate`. Only the first mesh is supported. Updating non-instanced
 * attributes can be expensive on large meshes.
**/
@:publicFields
class ModelProperties {
	/** Material used by the model. **/
	static var material(default, never) = new Property<MaterialResourceReference>("material");

	/**
	 * The current animation set on the component. Read-only.
	**/
	static var animation(default, never) = new Property<Hash>("animation");

	/**
	 * The normalized animation cursor.
	 *
	 * Please note that model events may not fire as expected when the cursor is manipulated directly.
	**/
	static var cursor(default, never) = new Property<Float>("cursor");

	/**
	 * The animation playback rate. A multiplier to the animation playback rate.
	**/
	static var playback_rate(default, never) = new Property<Float>("playback_rate");

	/**
	 * (READ ONLY) Returns the texture path hash of the model. Used for getting/setting resource data
	**/
	static var texture0(default, never) = new Property<Hash>("texture0");
}

/** *
 * Axis-aligned bounding box data used by model.get_aabb and model.get_mesh_aabb.
**/
typedef ModelAabb = {
	/** Minimum corner (x,y,z) */
	var min:Vector3;

	/** Maximum corner (x,y,z) */
	var max:Vector3;
}
