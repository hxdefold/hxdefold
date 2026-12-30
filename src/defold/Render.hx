package defold;

import haxe.extern.EitherType;
import defold.types.*;
import defold.types.util.LuaArray;

/** *
 * Rendering functions, messages and constants. The "render" namespace is
 * accessible only from render scripts.
 *
 * See `RenderMessages` for related messages.
**/
@:native("_G.render")
extern final class Render {
	/**
	 * Clears the active render target.
	 *
	 * Clear buffers in the currently enabled render target with specified value.
	 *
	 * @param buffers Table with keys specifying which buffers to clear and values set to clear values.
	**/
	static function clear(buffers:RenderClearBuffers):Void;

	/**
	 * Create a new constant buffer..
	 *
	 * Constant buffers are used to set shader program variables and are optionally passed to the `Render.draw`
	 * function. The buffer's constant elements can be indexed like an ordinary Lua table, but you can't iterate
	 * over them with pairs() or ipairs().
	 *
	 * @return new constant buffer
	**/
	@:native('constant_buffer')
	static function constantBuffer():RenderConstantBuffer;

	/**
	 * Deletes a render target.
	 *
	 * @param renderTarget render target to delete
	**/
	@:native('delete_render_target')
	static function deleteRenderTarget(renderTarget:RenderTarget):Void;

	/**
	 * Disables the currently enabled material.
	 *
	 * If a material is currently enabled, disable it.
	**/
	@:native('disable_material')
	static function disableMaterial():Void;

	/**
	 * Disables a render state.
	 *
	 * @param state state to enable
	**/
	@:native('disable_state')
	static function disableState(state:RenderState):Void;

	/**
	 * Disables a texture for a render target.
	 *
	 * @param unit texture unit to enable disable for
	**/
	@:native('disable_texture')
	static function disableTexture(binding:EitherType<Int, HashOrString>):Void;

	/**
	 * Draws all objects matching a predicate.
	 *
	 * Draws all objects that match a specified predicate. An optional constant buffer can be
	 * provided to override the default constants. If no constants buffer is provided, a default
	 * system constants buffer is used containing constants as defined in materials and set through
	 * `*.set_constant()` and `*.reset_constant()` on visual components.
	 *
	 * @param predicate predicate to draw for
	 * @param options optional table with properties
	**/
	static function draw(predicate:RenderPredicate, ?options:RenderDrawOptions):Void;

	/**
	 * Draws all 3d debug graphics such as lines drawn with "draw_line" messages and physics visualization.
	**/
	@:native('draw_debug3d')
	static function drawDebug3d(?options:RenderDebugDrawOptions):Void;

	/**
	 * Enables a material.
	 *
	 * If another material was already enabled, it will be automatically disabled.
	 *
	 * @param materialId material id to enable
	**/
	@:native('enable_material')
	static function enableMaterial(materialId:HashOrString):Void;

	/**
	 * Enables a render state.
	 *
	 * @param state state to enable
	**/
	@:native('enable_state')
	static function enableState(state:RenderState):Void;

	/**
	 * Binds a texture to a unit or named sampler. A draw call can use up to 16 texture units. A named sampler takes precedence
	 * when both bindings refer to the same shader location.
	 *
	 * @param binding texture unit or sampler name
	 * @param handleOrName texture handle, render target or named render target resource
	 * @param bufferType render target attachment, defaults to color attachment 0
	**/
	@:native('enable_texture')
	static function enableTexture(binding:EitherType<Int, HashOrString>, handleOrName:EitherType<RenderTarget, EitherType<TextureResourceHandle, HashOrString>>,
		?bufferType:RenderBufferType):Void;

	/**
	 * Set or reset a compute program.
	 *
	 * @param compute Optional compute program to set. Omit or set to null to disable.
	**/
	@:native('set_compute')
	static function setCompute(?compute:HashOrString):Void;

	/**
	 * Dispatch the currently set compute program.
	 *
	 * @param x Number of workgroups in X
	 * @param y Number of workgroups in Y
	 * @param z Number of workgroups in Z
	 * @param options Optional table with properties (e.g. constants)
	**/
	@:native('dispatch_compute')
	static function dispatchCompute(x:Int, y:Int, z:Int, ?options:RenderComputeOptions):Void;

	/**
	 * Gets the window height, as specified for the project.
	 *
	 * @return specified window height
	**/
	@:pure
	@:native('get_height')
	static function getHeight():Int;

	/**
	 * Retrieve a buffer height from a render target.
	 *
	 * @param renderTarget render target from which to retrieve the buffer height
	 * @param bufferType which type of buffer to retrieve the height from
	 * @return the height of the render target buffer texture
	**/
	@:pure
	@:native('get_render_target_height')
	static function getRenderTargetHeight(renderTarget:EitherType<RenderTarget, HashOrString>, bufferType:RenderBufferType):Int;

	/**
	 * Retrieve a buffer width from a render target.
	 *
	 * @param renderTarget render target from which to retrieve the buffer width
	 * @param bufferType which type of buffer to retrieve the width from
	 * @return the width of the render target buffer texture
	**/
	@:pure
	@:native('get_render_target_width')
	static function getRenderTargetWidth(renderTarget:EitherType<RenderTarget, HashOrString>, bufferType:RenderBufferType):Int;

	/**
	 * Gets the window width, as specified for the project.
	 *
	 * @return specified window width
	**/
	@:pure
	@:native('get_width')
	static function getWidth():Int;

	/**
	 * Gets the actual window height.
	 *
	 * @return actual window height
	**/
	@:pure
	@:native('get_window_height')
	static function getWindowHeight():Int;

	/**
	 * Gets the actual window width.
	 *
	 * @return actual window width
	**/
	@:pure
	@:native('get_window_width')
	static function getWindowWidth():Int;

	/**
	 * Creates a new render predicate.
	 *
	 * This function returns a new render predicate for objects with materials matching
	 * the provided material tags. The provided tags are combined into a bit mask
	 * for the predicate. If multiple tags are provided, the predicate matches materials
	 * with all tags ANDed together.
	 *
	 * The current limit to the number of tags that can be defined is `64`.
	 *
	 * @param predicates table of tags that the predicate should match (table).
	 * @param sampleCount samples per pixel for all attachments. Defaults to 1. The adapter normalizes the count.
	 * @return new predicate
	**/
	static function predicate(predicates:LuaArray<HashOrString>):RenderPredicate;

	/**
	 * Creates a render target with at least one color, depth or stencil attachment.
	 * Attachments are keyed by buffer type and must be at least one pixel wide and high.
	 * Cubemap attachments must be square and equally sized. Cubemaps use one sample.
	 *
	 * @param parameters attachment settings
	 * @param sampleCount samples per pixel for all attachments. Defaults to 1. The adapter normalizes the count.
	 * @param type texture type, either 2D (default) or cubemap
	**/
	static inline function renderTarget(parameters:lua.Table<RenderBufferType, RenderTargetParameters>,
			?sampleCount:Int, ?type:Graphics.GraphicsTextureType):RenderTarget {
		if (sampleCount != null)
			untyped __lua__("{0}.sample_count = {1}", parameters, sampleCount);
		if (type != null)
			untyped __lua__("{0}.type = {1}", parameters, type);
		return renderTarget_(parameters);
	}

	@:native('render_target')
	private static function renderTarget_(parameters:lua.Table<RenderBufferType, RenderTargetParameters>):RenderTarget;

	/**
	 * Sets the blending function.
	 *
	 * @param sourceFactor source factor
	 * @param destinationFactor destination factor
	**/
	@:native('set_blend_func')
	static function setBlendFunc(sourceFactor:RenderBlendFactor, destinationFactor:RenderBlendFactor):Void;

	/** Sets separate source and destination blend factors for color and alpha. **/
	@:native('set_blend_func_separate')
	static function setBlendFuncSeparate(sourceFactorColor:RenderBlendFactor, destinationFactorColor:RenderBlendFactor,
		sourceFactorAlpha:RenderBlendFactor, destinationFactorAlpha:RenderBlendFactor):Void;

	/** Sets the color and alpha blend equations independently. **/
	@:native('set_blend_equation_separate')
	static function setBlendEquationSeparate(equationColor:Graphics.GraphicsBlendEquation, equationAlpha:Graphics.GraphicsBlendEquation):Void;

	/**
	 * Sets the color mask.
	 *
	 * @param red red mask
	 * @param green green mask
	 * @param blue blue mask
	 * @param alpha alpha mask
	**/
	@:native('set_color_mask')
	static function setColorMask(red:Bool, green:Bool, blue:Bool, alpha:Bool):Void;

	/**
	 * Sets the cull face.
	 *
	 * @param faceType face type
	**/
	@:native('set_cull_face')
	static function setCullFace(faceType:RenderCullFaceType):Void;

	/**
	 * Sets the depth test function.
	 *
	 * @param func depth test function
	**/
	@:native('set_depth_func')
	static function setDepthFunc(func:RenderCompareFunc):Void;

	/**
	 * Sets the depth mask.
	 *
	 * @param depth depth mask
	**/
	@:native('set_depth_mask')
	static function setDepthMask(depth:Bool):Void;

	/**
	 * Sets the polygon offset.
	 *
	 * @param factor polygon offset factor
	 * @param units polygon offset units
	**/
	@:native('set_polygon_offset')
	static function setPolygonOffset(factor:Float, units:Float):Void;

	/**
	 * Sets the projection matrix to use when rendering.
	 *
	 * @param matrix projection matrix
	**/
	@:native('set_projection')
	static function setProjection(matrix:Matrix4):Void;

	/**
	 * Set or reset the active camera for rendering.
	 *
	 * @param camera Optional camera id to use. Omit or set to null to reset.
	 * @param options Optional table with behaviour parameters.
	**/
	@:native('set_camera')
	static function setCamera(?camera:HashOrStringOrUrl, ?options:SetCameraOptions):Void;

	/**
	 * Sets a render target. Subsequent draw operations will be to the
	 * render target until it is replaced by a subsequent call to set_render_target.
	 *
	 * @param renderTarget render target to set. Omit it or use `RenderTarget.Default` for the default target
	 * @param options optional table with behaviour parameters
	**/
	@:native('set_render_target')
	static function setRenderTarget(?renderTarget:EitherType<RenderTarget, HashOrString>, ?options:SetRenderTargetOptions):Void;

	/**
	 * Sets the render target size. Dimensions must be positive and cubemap targets must be square.
	 *
	 * @param renderTarget render target to set size for
	 * @param width new render target width
	 * @param height new render target height
	**/
	@:native('set_render_target_size')
	static function setRenderTargetSize(renderTarget:EitherType<RenderTarget, HashOrString>, width:Int, height:Int):Void;

	/**
	 * Sets the stencil test function.
	 *
	 * @param func stencil test function
	 * @param ref reference value for the stencil test
	 * @param mask mask that is ANDed with both the reference value and the stored stencil value when the test is done
	**/
	@:native('set_stencil_func')
	static function setStencilFunc(func:RenderCompareFunc, ref:Float, mask:Int):Void;

	/**
	 * Sets the stencil mask.
	 *
	 * @param mask stencil mask (number)
	**/
	@:native('set_stencil_mask')
	static function setStencilMask(mask:Int):Void;

	/**
	 * Sets the stencil operator.
	 *
	 * @param sfail action to take when the stencil test fails
	 * @param dpfail the stencil action when the stencil test passes
	 * @param dppass the stencil action when both the stencil test and the depth test pass, or when the stencil test passes and either there is no depth buffer or depth testing is not enabled
	**/
	@:native('set_stencil_op')
	static function setStencilOp(sfail:RenderStencilOp, dpfail:RenderStencilOp, dppass:RenderStencilOp):Void;

	/**
	 * Sets the view matrix to use when rendering.
	 *
	 * @param matrix view matrix to set
	**/
	@:native('set_view')
	static function setView(matrix:Matrix4):Void;

	/**
	 * Set a listener for render context events.
	 *
	 * @param callback Optional callback function. Omit or set to null to remove listener.
	**/
	static inline function setListener(?callback:RenderContextEvent->Void):Void {
		setListener_(callback == null ? null : (self, event) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(event);
			untyped __lua__('_G._hxdefold_self_ = nil');
		});
	}

	@:native('set_listener') private static function setListener_(callback:(Any, RenderContextEvent) -> Void):Void;

	/**
	 * Sets the render viewport.
	 *
	 * @param x left corner
	 * @param y bottom corner
	 * @param width viewport width
	 * @param height viewport height
	**/
	@:native('set_viewport')
	static function setViewport(x:Int, y:Int, width:Int, height:Int):Void;
}

/** *
 * Table type for the `Render.clear` argument.
**/
typedef RenderClearBuffers = lua.Table<RenderBufferType, EitherType<Vector4, Float>>;

/** *
 * Messages related to the `Render` module.
**/
@:publicFields
class RenderMessages {
	/**
	 * Set render clear color.
	 *
	 * This is the color that appears on the screen where nothing is rendered, i.e. background.
	**/
	static var clear_color(default, never) = new Message<RenderMessageClearColor>("clear_color");

	/**
	 * Draw a text on the screen.
	 *
	 * Draw a text on the screen. This should be used for debugging purposes only.
	**/
	static var draw_debug_text(default, never) = new Message<RenderMessageDrawDebugText>("draw_debug_text");

	/**
	 * Draw a line on the screen.
	 *
	 * This should mostly be used for debugging purposes.
	**/
	static var draw_line(default, never) = new Message<RenderMessageDrawLine>("draw_line");

	/**
	 * Draw a text on the screen.
	 *
	 * This should mostly be used for debugging purposes.
	**/
	static var draw_text(default, never) = new Message<RenderMessageDrawText>("draw_text");

	/**
	 * Resizes the window.
	 *
	 * Set the size of the game window. Only works on desktop platforms.
	**/
	static var resize(default, never) = new Message<RenderMessageResize>("resize");

	/**
	 * Reports a window size change.
	 *
	 * Reports a change in window size. This is initiated on window resize on desktop or by orientation changes
	 * on mobile devices.
	**/
	static var window_resized(default, never) = new Message<RenderMessageWindowResized>("window_resized");

	/**
	 * The camera component that has camera focus will sent set_view_projection messages to the @render socket.
	**/
	static var set_view_projection(default, never) = new Message<RenderMessageSetViewProjection>("set_view_projection");

	/**
	 * The stretch projection stretches the view when the window resizes.
	**/
	static var use_stretch_projection(default, never) = new Message<RenderMessageUseStretchProjection>("use_stretch_projection");

	/**
	 * The fixed fit projection keeps the aspect ratio and shows more of the game when the window resizes.
	**/
	static var use_fixed_fit_projection(default, never) = new Message<RenderMessageUseFixedFitProjection>("use_fixed_fit_projection");

	/**
	 * The fixed projection keeps the aspect ratio and has a zoom to show more or less of the game.
	**/
	static var use_fixed_projection(default, never) = new Message<RenderMessageUseFixedProjection>("use_fixed_projection");

	/**
	 * Suitable for 3D games. Enables the perspective projection provided from a camera component .
	**/
	static var use_camera_projection(default, never) = new Message<Void>("use_camera_projection");
}

/** *
 * Data for the `RenderMessages.set_view_projection` message.
**/
typedef RenderMessageSetViewProjection = {
	var view:Matrix4;
	var projection:Matrix4;
}

/** *
 * Data for the `RenderMessages.use_stretch_projection` message.
**/
typedef RenderMessageUseStretchProjection = {
	/**
	 * near clipping plane
	**/
	var ?near:Float;

	/**
	 * far clipping plane
	**/
	var ?far:Float;
}

/** *
 * Data for the `RenderMessages.use_fixed_fit_projection` message.
**/
typedef RenderMessageUseFixedFitProjection = {
	/**
	 * near clipping plane
	**/
	var ?near:Float;

	/**
	 * far clipping plane
	**/
	var ?far:Float;
}

/** *
 * Data for the `RenderMessages.use_fixed_projection` message.
**/
typedef RenderMessageUseFixedProjection = {
	/**
	 * near clipping plane
	**/
	var ?near:Float;

	/**
	 * far clipping plane
	**/
	var ?far:Float;

	/**
	 * view zoom
	**/
	var ?zoom:Float;
}

/** *
 * Data for the `RenderMessages.clear_color` message.
**/
typedef RenderMessageClearColor = {
	/**
	 * color to use as clear color
	**/
	var color:Vector4;
}

/** *
 * Data for the `RenderMessages.draw_debug_text` message.
**/
typedef RenderMessageDrawDebugText = {
	/**
	 * position of the text
	**/
	var position:Vector3;

	/**
	 * the text to draw
	**/
	var text:String;

	/**
	 * color of the text
	**/
	var color:Vector4;
}

/** *
 * Data for the `RenderMessages.draw_line` message.
**/
typedef RenderMessageDrawLine = {
	/**
	 * Start point of the line
	**/
	var start_point:Vector3;

	/**
	 * End point of the line
	**/
	var end_point:Vector3;

	/**
	 * Color of the line
	**/
	var color:Vector4;
}

/** *
 * Data for the `RenderMessages.draw_text` message.
**/
typedef RenderMessageDrawText = {
	/**
	 * Position of the text
	**/
	var position:Vector3;

	/**
	 * The text to draw
	**/
	var text:String;
}

/** *
 * Data for the `RenderMessages.resize` message.
**/
typedef RenderMessageResize = {
	/**
	 * The new window height
	**/
	var height:Int;

	/**
	 * The new window width
	**/
	var width:Int;
}

/** *
 * Render buffer types.
**/
typedef RenderBufferType = Graphics.GraphicsBufferType;

/** *
 * Data for the `RenderMessages.window_resized` message.
**/
typedef RenderMessageWindowResized = {
	/**
	 * the new window height
	**/
	var height:Int;

	/**
	 * the new window width
	**/
	var width:Int;
}

/** *
 * Rendering constant buffer.
 *
 * The buffer's constant elements can be indexed like an ordinary Lua table,
 * but you can't iterate over them with pairs() or ipairs().
**/
extern final class RenderConstantBuffer implements Dynamic<Dynamic> {}

/** *
 * Rendering target.
**/
@:native("_G.render")
extern enum abstract RenderTarget({}) {
	@:native('RENDER_TARGET_DEFAULT')
	var Default;
}

/** *
 * Type of the `parameters` argument of the `Render.render_target` method.
**/
typedef RenderTargetParameters = {
	var format:RenderFormat;
	var width:Int;
	var height:Int;
	var ?min_filter:RenderFilter;
	var ?mag_filter:RenderFilter;
	var ?u_wrap:RenderWrap;
	var ?v_wrap:RenderWrap;
	var ?w_wrap:RenderWrap;
	var ?flags:RenderTargetFlags;
}

/** *
 * Type of the `RenderTargetParameters.format` field.
**/
typedef RenderFormat = Graphics.GraphicsTextureFormat;

/** *
 * Type of the `RenderTargetParameters.min_filter` (and `mag_filter`) field.
**/
typedef RenderFilter = Graphics.GraphicsTextureFilter;

/** *
 * Type of the `RenderTargetParameters.u_wrap` (and `v_wrap`) field.
**/
typedef RenderWrap = Graphics.GraphicsTextureWrap;

/** *
 * Type of the `RenderTargetParameters.u_wrap` (and `v_wrap`) field.
**/
@:native("_G.render")
extern enum abstract RenderTargetFlags({}) {
	/**
	 * (only applicable to depth and stencil buffers)
	**/
	@:native('TEXTURE_BIT')
	var TextureBit;
}

/** *
 * Rendering states enumeration.
**/
typedef RenderState = Graphics.GraphicsState;

/** *
 * Render predicate used in `Render.draw` and created by `Render.predicate`.
**/
extern final class RenderPredicate {}

/** *
 * Render blend functions enumeration (see `Render.set_blend_func`).
**/
typedef RenderBlendFactor = Graphics.GraphicsBlendFactor;

/** *
 * Rendering cull face type enumeration (see `Render.set_cull_face`).
**/
typedef RenderCullFaceType = Graphics.GraphicsFaceType;

/** *
 * Compare functions enumeration (used in `Render.set_depth_func` and `Render.set_stencil_func`).
**/
typedef RenderCompareFunc = Graphics.GraphicsCompareFunc;

/** *
 * Stencil operations enumeration (see `Render.set_stencil_func`).
**/
typedef RenderStencilOp = Graphics.GraphicsStencilOp;

/** *
 * Frustum planes options (see `Render.draw`).
**/
@:native("_G.render")
extern enum abstract RenderDrawFrustumPlanes({}) {
	/**
	 * The left, right, top and bottom sides of the frustum.
	**/
	@:native('FRUSTUM_PLANES_SIDES')
	var Sides;

	/**
	 * All 6 sides of the frustum.
	**/
	@:native('FRUSTUM_PLANES_ALL')
	var All;
}

/** *
 * Options for the `Render.set_render_target`.
**/
typedef SetRenderTargetOptions = {
	/** Face to draw into on a cubemap target. Defaults to positive X. **/
	var ?face:Graphics.GraphicsCubemapFace;

	/**
	 * Transient frame buffer types are only valid while the render target is active, i.e becomes undefined when a new target is set by a subsequent call to `Render.set_render_target`.
	 * Default is all non-transient. Be aware that some hardware uses a combined depth stencil buffer and when this is the case both are considered non-transient if exclusively selected!
	 * A buffer type defined that doesn't exist in the render target is silently ignored
	**/
	var ?transient:LuaArray<RenderBufferType>;
}

typedef RenderDrawOptions = {
	/**
	 * A frustum matrix used to cull renderable items. (E.g. local frustum = proj * view).
	**/
	var ?frustum:Matrix4;

	/**
	 * Determines which sides of the frustum will be used. Default is `Sides`.
	**/
	var ?frustum_planes:RenderDrawFrustumPlanes;

	/**
	 * Constants are captured when the draw is submitted.
	**/
	var ?constants:RenderConstantBuffer;

	/**
	 * Order to sort draw calls (optional)
	**/
	var ?sort_order:RenderSortOrder;
}

/** *
 * Options for Render.draw_debug3d
**/
typedef RenderDebugDrawOptions = {
	/** Use this frustum matrix to cull debug draw items */
	var ?frustum:Matrix4;

	/** Which frustum planes to use */
	var ?frustum_planes:RenderDrawFrustumPlanes;
}

/** *
 * Options for Render.dispatch_compute
**/
typedef RenderComputeOptions = {
	/** Optional constants buffer. Values are captured when the dispatch is submitted. */
	var ?constants:RenderConstantBuffer;
}

/** *
 * Options for Render.set_camera
**/
typedef SetCameraOptions = {
	/** If true, use the camera frustum for culling when drawing */
	var ?use_frustum:Bool;
}

/** *
 * Render draw sort order
**/
@:native("_G.render")
extern enum abstract RenderSortOrder({}) {
	@:native('SORT_BACK_TO_FRONT')
	var BackToFront;
	@:native('SORT_FRONT_TO_BACK')
	var FrontToBack;
	@:native('SORT_NONE')
	var None;
}

/** *
 * Render context events for set_listener callback
**/
@:native("_G.render")
extern enum abstract RenderContextEvent({}) {
	@:native('CONTEXT_EVENT_CONTEXT_LOST')
	var ContextLost;
	@:native('CONTEXT_EVENT_CONTEXT_RESTORED')
	var ContextRestored;
}
