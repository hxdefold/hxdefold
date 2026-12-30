package defold;

import defold.types.util.LuaArray;

/** Graphics functions and constants. **/
@:native("_G.graphics")
extern final class Graphics {
	/** Graphics adapters linked into this engine build. **/
	@:native('get_engine_adapters')
	static function getEngineAdapters():LuaArray<String>;

	/** Metadata, limits, features and extensions of the active graphics adapter. **/
	@:native('get_adapter_info')
	static function getAdapterInfo():GraphicsAdapterInfo;
}

typedef GraphicsAdapterInfo = {
	var family:String;
	var version_major:Int;
	var version_minor:Int;
	var limits:GraphicsLimits;
	var features:LuaArray<GraphicsContextFeature>;
	var extensions:LuaArray<String>;
}

typedef GraphicsLimits = {
	var max_texture_size_2d:Int;
	var max_texture_size_3d:Int;
	var max_texture_size_cube:Int;
	var max_texture_array_layers:Int;
	var max_framebuffer_width:Int;
	var max_framebuffer_height:Int;
	var max_color_attachments:Int;
	var max_samplers_per_stage:Int;
	var max_textures_per_stage:Int;
	var max_vertex_attributes:Int;
	var max_vertex_buffers:Int;
	var max_compute_workgroup_size_x:Int;
	var max_compute_workgroup_size_y:Int;
	var max_compute_workgroup_size_z:Int;
	var max_compute_workgroup_invocations:Int;
	var max_compute_shared_memory_size:Int;
	var max_uniform_buffer_range:Int;
	var max_storage_buffer_range:Int;
}

/** *
 * Texture formats and related graphics constants moved from render/resource.
 * These are exposed as enums to allow type-safe usage and availability checks
 * when the constant may be missing on some devices (null underlying value).
 **/
@:native("_G.graphics")
extern enum abstract GraphicsTextureFormat(Null<Int>) {
	@:native('TEXTURE_FORMAT_DEPTH') var Depth;
	@:native('TEXTURE_FORMAT_STENCIL') var Stencil;
	@:native('TEXTURE_FORMAT_LUMINANCE_ALPHA') var LuminanceAlpha;
	@:native('TEXTURE_FORMAT_RGB_16BPP') var Rgb16Bpp;
	@:native('TEXTURE_FORMAT_RGBA_16BPP') var Rgba16Bpp;
	@:native('TEXTURE_FORMAT_RGB_PVRTC_2BPPV1') var RgbPvrtc2Bppv1;
	@:native('TEXTURE_FORMAT_RGB_PVRTC_4BPPV1') var RgbPvrtc4Bppv1;
	@:native('TEXTURE_FORMAT_RGBA_PVRTC_2BPPV1') var RgbaPvrtc2Bppv1;
	@:native('TEXTURE_FORMAT_RGBA_PVRTC_4BPPV1') var RgbaPvrtc4Bppv1;
	@:native('TEXTURE_FORMAT_RGB_ETC1') var RgbEtc1;
	@:native('TEXTURE_FORMAT_R_ETC2') var REtc2;
	@:native('TEXTURE_FORMAT_RG_ETC2') var RgEtc2;
	@:native('TEXTURE_FORMAT_RGBA_ETC2') var RgbaEtc2;
	@:native('TEXTURE_FORMAT_RGBA32UI') var Rgba32Ui;
	@:native('TEXTURE_FORMAT_BGRA8U') var Bgra8U;
	@:native('TEXTURE_FORMAT_R32UI') var R32Ui;
	@:native('TEXTURE_FORMAT_LUMINANCE') var Luminance;
	@:native('TEXTURE_FORMAT_RGB') var Rgb;
	@:native('TEXTURE_FORMAT_RGBA') var Rgba;
	@:native('TEXTURE_FORMAT_RGBA_ASTC_4X4') var RgbaAstc4x4;
	@:native('TEXTURE_FORMAT_RGB_BC1') var RgbBc1;
	@:native('TEXTURE_FORMAT_RGBA_BC3') var RgbaBc3;
	@:native('TEXTURE_FORMAT_R_BC4') var RBc4;
	@:native('TEXTURE_FORMAT_RG_BC5') var RgBc5;
	@:native('TEXTURE_FORMAT_RGBA_BC7') var RgbaBc7;
	@:native('TEXTURE_FORMAT_RGB16F') var Rgb16f;
	@:native('TEXTURE_FORMAT_RGB32F') var Rgb32f;
	@:native('TEXTURE_FORMAT_RGBA16F') var Rgba16f;
	@:native('TEXTURE_FORMAT_RGBA32F') var Rgba32f;
	@:native('TEXTURE_FORMAT_R16F') var R16f;
	@:native('TEXTURE_FORMAT_RG16F') var Rg16f;
	@:native('TEXTURE_FORMAT_R32F') var R32f;
	@:native('TEXTURE_FORMAT_RG32F') var Rg32f;

	/** Whether the active adapter supports this format. **/
	public inline function isAvailable():Bool {
		return this != null;
	}
}

@:native("_G.graphics")
extern enum abstract GraphicsTextureType(Null<Int>) {
	@:native('TEXTURE_TYPE_2D') var Type2D;
	@:native('TEXTURE_TYPE_2D_ARRAY') var Type2DArray;
	@:native('TEXTURE_TYPE_3D') var Type3D;
	@:native('TEXTURE_TYPE_CUBE_MAP') var TypeCubeMap;
	@:native('TEXTURE_TYPE_IMAGE_2D') var TypeImage2D;
	@:native('TEXTURE_TYPE_IMAGE_3D') var TypeImage3D;
}

@:native("_G.graphics")
extern enum abstract GraphicsCubemapFace(Int) {
	@:native('CUBEMAP_FACE_POSITIVE_X') var PositiveX;
	@:native('CUBEMAP_FACE_NEGATIVE_X') var NegativeX;
	@:native('CUBEMAP_FACE_POSITIVE_Y') var PositiveY;
	@:native('CUBEMAP_FACE_NEGATIVE_Y') var NegativeY;
	@:native('CUBEMAP_FACE_POSITIVE_Z') var PositiveZ;
	@:native('CUBEMAP_FACE_NEGATIVE_Z') var NegativeZ;
}

@:native("_G.graphics")
extern enum abstract GraphicsTextureWrap({}) {
	@:native('TEXTURE_WRAP_CLAMP_TO_BORDER') var ClampToBorder;
	@:native('TEXTURE_WRAP_CLAMP_TO_EDGE') var ClampToEdge;
	@:native('TEXTURE_WRAP_MIRRORED_REPEAT') var MirroredRepeat;
	@:native('TEXTURE_WRAP_REPEAT') var Repeat;
}

@:native("_G.graphics")
extern enum abstract GraphicsTextureFilter({}) {
	@:native('TEXTURE_FILTER_DEFAULT') var Default;
	@:native('TEXTURE_FILTER_LINEAR') var Linear;
	@:native('TEXTURE_FILTER_LINEAR_MIPMAP_LINEAR') var LinearMipmapLinear;
	@:native('TEXTURE_FILTER_LINEAR_MIPMAP_NEAREST') var LinearMipmapNearest;
	@:native('TEXTURE_FILTER_NEAREST') var Nearest;
	@:native('TEXTURE_FILTER_NEAREST_MIPMAP_LINEAR') var NearestMipmapLinear;
	@:native('TEXTURE_FILTER_NEAREST_MIPMAP_NEAREST') var NearestMipmapNearest;
}

@:native("_G.graphics")
extern enum abstract GraphicsCompareFunc({}) {
	@:native('COMPARE_FUNC_NEVER') var Never;
	@:native('COMPARE_FUNC_LESS') var Less;
	@:native('COMPARE_FUNC_LEQUAL') var LessEqual;
	@:native('COMPARE_FUNC_GREATER') var Greater;
	@:native('COMPARE_FUNC_GEQUAL') var GreaterEqual;
	@:native('COMPARE_FUNC_EQUAL') var Equal;
	@:native('COMPARE_FUNC_NOTEQUAL') var NotEqual;
	@:native('COMPARE_FUNC_ALWAYS') var Always;
}

@:native("_G.graphics")
extern enum abstract GraphicsStencilOp({}) {
	@:native('STENCIL_OP_KEEP') var Keep;
	@:native('STENCIL_OP_ZERO') var Zero;
	@:native('STENCIL_OP_REPLACE') var Replace;
	@:native('STENCIL_OP_INCR') var Incr;
	@:native('STENCIL_OP_INCR_WRAP') var IncrWrap;
	@:native('STENCIL_OP_DECR') var Decr;
	@:native('STENCIL_OP_DECR_WRAP') var DecrWrap;
	@:native('STENCIL_OP_INVERT') var Invert;
}

@:native("_G.graphics")
extern enum abstract GraphicsFaceType({}) {
	@:native('FACE_TYPE_FRONT') var Front;
	@:native('FACE_TYPE_BACK') var Back;
	@:native('FACE_TYPE_FRONT_AND_BACK') var FrontAndBack;
}

@:native("_G.graphics")
extern enum abstract GraphicsState({}) {
	@:native('STATE_DEPTH_TEST') var DepthTest;
	@:native('STATE_STENCIL_TEST') var StencilTest;
	@:native('STATE_BLEND') var Blend;
	@:native('STATE_ALPHA_TEST') var AlphaTest;
	@:native('STATE_CULL_FACE') var CullFace;
	@:native('STATE_POLYGON_OFFSET_FILL') var PolygonOffsetFill;
	@:native('STATE_SCISSOR_TEST') var ScissorTest;
}

@:native("_G.graphics")
extern enum abstract GraphicsBufferType(Int) to Int {
	@:native('BUFFER_TYPE_COLOR0_BIT') var Color0Bit;
	@:native('BUFFER_TYPE_COLOR1_BIT') var Color1Bit;
	@:native('BUFFER_TYPE_COLOR2_BIT') var Color2Bit;
	@:native('BUFFER_TYPE_COLOR3_BIT') var Color3Bit;
	@:native('BUFFER_TYPE_DEPTH_BIT') var DepthBit;
	@:native('BUFFER_TYPE_STENCIL_BIT') var StencilBit;
}

@:native("_G.graphics")
extern enum abstract GraphicsBlendFactor({}) {
	@:native('BLEND_FACTOR_ZERO') var Zero;
	@:native('BLEND_FACTOR_ONE') var One;
	@:native('BLEND_FACTOR_SRC_COLOR') var SrcColor;
	@:native('BLEND_FACTOR_ONE_MINUS_SRC_COLOR') var OneMinusSrcColor;
	@:native('BLEND_FACTOR_DST_COLOR') var DstColor;
	@:native('BLEND_FACTOR_ONE_MINUS_DST_COLOR') var OneMinusDstColor;
	@:native('BLEND_FACTOR_SRC_ALPHA') var SrcAlpha;
	@:native('BLEND_FACTOR_ONE_MINUS_SRC_ALPHA') var OneMinusSrcAlpha;
	@:native('BLEND_FACTOR_DST_ALPHA') var DstAlpha;
	@:native('BLEND_FACTOR_ONE_MINUS_DST_ALPHA') var OneMinusDstAlpha;
	@:native('BLEND_FACTOR_SRC_ALPHA_SATURATE') var SrcAlphaSaturate;
	@:native('BLEND_FACTOR_CONSTANT_COLOR') var ConstantColor;
	@:native('BLEND_FACTOR_ONE_MINUS_CONSTANT_COLOR') var OneMinusConstantColor;
	@:native('BLEND_FACTOR_CONSTANT_ALPHA') var ConstantAlpha;
	@:native('BLEND_FACTOR_ONE_MINUS_CONSTANT_ALPHA') var OneMinusConstantAlpha;
}

@:native("_G.graphics")
extern enum abstract GraphicsBlendEquation(Int) {
	@:native('BLEND_EQUATION_ADD') var Add;
	@:native('BLEND_EQUATION_SUBTRACT') var Subtract;
	@:native('BLEND_EQUATION_REVERSE_SUBTRACT') var ReverseSubtract;
	@:native('BLEND_EQUATION_MIN') var Min;
	@:native('BLEND_EQUATION_MAX') var Max;
}

@:native("_G.graphics")
extern enum abstract GraphicsContextFeature(Int) {
	@:native('CONTEXT_FEATURE_MULTI_TARGET_RENDERING') var MultiTargetRendering;
	@:native('CONTEXT_FEATURE_3D_TEXTURES') var Textures3D;
	@:native('CONTEXT_FEATURE_TEXTURE_ARRAY') var TextureArray;
	@:native('CONTEXT_FEATURE_COMPUTE_SHADER') var ComputeShader;
	@:native('CONTEXT_FEATURE_STORAGE_BUFFER') var StorageBuffer;
	@:native('CONTEXT_FEATURE_VSYNC') var Vsync;
	@:native('CONTEXT_FEATURE_INSTANCING') var Instancing;
	@:native('CONTEXT_FEATURE_ASTC_ARRAY_TEXTURES') var AstcArrayTextures;
	@:native('CONTEXT_FEATURE_BLEND_EQUATION_MIN_MAX') var BlendEquationMinMax;
}

@:native("_G.graphics")
extern enum abstract GraphicsDataType(Int) {
	@:native('DATA_TYPE_BYTE') var Byte;
	@:native('DATA_TYPE_UNSIGNED_BYTE') var UnsignedByte;
	@:native('DATA_TYPE_SHORT') var Short;
	@:native('DATA_TYPE_UNSIGNED_SHORT') var UnsignedShort;
	@:native('DATA_TYPE_INT') var Int;
	@:native('DATA_TYPE_UNSIGNED_INT') var UnsignedInt;
	@:native('DATA_TYPE_FLOAT') var Float;
}

@:native("_G.graphics")
extern enum abstract GraphicsSemanticType(Int) {
	@:native('SEMANTIC_TYPE_NONE') var None;
	@:native('SEMANTIC_TYPE_POSITION') var Position;
	@:native('SEMANTIC_TYPE_TEXCOORD') var Texcoord;
	@:native('SEMANTIC_TYPE_PAGE_INDEX') var PageIndex;
	@:native('SEMANTIC_TYPE_COLOR') var Color;
	@:native('SEMANTIC_TYPE_NORMAL') var Normal;
	@:native('SEMANTIC_TYPE_TANGENT') var Tangent;
	@:native('SEMANTIC_TYPE_WORLD_MATRIX') var WorldMatrix;
	@:native('SEMANTIC_TYPE_NORMAL_MATRIX') var NormalMatrix;
	@:native('SEMANTIC_TYPE_BONE_WEIGHTS') var BoneWeights;
	@:native('SEMANTIC_TYPE_BONE_INDICES') var BoneIndices;
	@:native('SEMANTIC_TYPE_TEXTURE_TRANSFORM_2D') var TextureTransform2D;
	/** Per-instance morph target weights for instanced models. **/
	@:native('SEMANTIC_TYPE_MORPH_TARGET_WEIGHTS') var MorphTargetWeights;
}

@:native("_G.graphics")
extern enum abstract GraphicsCoordinateSpace(Int) {
	@:native('COORDINATE_SPACE_DEFAULT') var Default;
	@:native('COORDINATE_SPACE_WORLD') var World;
	@:native('COORDINATE_SPACE_LOCAL') var Local;
}

@:native("_G.graphics")
extern enum abstract GraphicsTextureUsageFlag(Int) to Int {
	@:native('TEXTURE_USAGE_FLAG_SAMPLE') var Sample;
	@:native('TEXTURE_USAGE_FLAG_MEMORYLESS') var Memoryless;
	@:native('TEXTURE_USAGE_FLAG_STORAGE') var Storage;
	@:native('TEXTURE_USAGE_FLAG_INPUT') var Input;
	@:native('TEXTURE_USAGE_FLAG_COLOR') var Color;
}

@:native("_G.graphics")
extern enum abstract GraphicsCompressionType(Int) {
	@:native('COMPRESSION_TYPE_DEFAULT') var Default;
	@:native('COMPRESSION_TYPE_WEBP') var Webp;
	@:native('COMPRESSION_TYPE_WEBP_LOSSY') var WebpLossy;
	@:native('COMPRESSION_TYPE_BASIS_UASTC') var BasisUastc;
	@:native('COMPRESSION_TYPE_BASIS_ETC1S') var BasisEtc1s;
}
