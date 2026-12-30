package defold;

import defold.types.*;
import defold.types.util.LuaArray;
import defold.Resource.ResourceTextureInfo;
import haxe.extern.EitherType;
import defold.Graphics.GraphicsDataType;
import defold.Graphics.GraphicsCoordinateSpace;
import defold.Graphics.GraphicsSemanticType;
import defold.Graphics.GraphicsDataType;
import defold.Graphics.GraphicsCoordinateSpace;
import defold.Graphics.GraphicsSemanticType;
import defold.Graphics.GraphicsTextureType;
import defold.Graphics.GraphicsTextureWrap;
import defold.Graphics.GraphicsTextureWrap;
import defold.Graphics.GraphicsTextureFilter;
import defold.Graphics.GraphicsTextureFilter;
import defold.Graphics.GraphicsTextureWrap;
import defold.Graphics.GraphicsTextureWrap;
import defold.Graphics.GraphicsTextureFilter;
import defold.Graphics.GraphicsTextureFilter;

/** Runtime inspection and updates of material resources. **/
@:native("_G.material")
extern final class Material {
	@:native('get_samplers')
	static function getSamplers(path:HashOrString):LuaArray<ShaderSampler>;

	/** Updates existing samplers by name. **/
	@:native('set_samplers')
	static function setSamplers(path:HashOrString, samplers:lua.Table<HashOrString, ShaderSamplerUpdate>):Void;

	@:native('get_constants')
	static function getConstants(path:HashOrString):LuaArray<ShaderConstant>;

	/** Updates existing constants by name. **/
	@:native('set_constants')
	static function setConstants(path:HashOrString, constants:lua.Table<HashOrString, ShaderConstantUpdate>):Void;

	@:native('get_textures')
	static function getTextures(path:HashOrString):LuaArray<ResourceTextureInfo>;

	/** Updates existing textures by name. **/
	@:native('set_textures')
	static function setTextures(path:HashOrString, textures:lua.Table<HashOrString, HashOrString>):Void;

	@:native('get_vertex_attributes')
	static function getVertexAttributes(path:HashOrString):LuaArray<MaterialVertexAttribute>;

	/** Updates existing vertex attributes by name. **/
	@:native('set_vertex_attributes')
	static function setVertexAttributes(path:HashOrString, vertexAttributes:lua.Table<HashOrString, MaterialVertexAttributeUpdate>):Void;
}

typedef MaterialVertexAttribute = {
	var name:Hash;
	var value:ShaderValue;
	var normalize:Bool;
	var data_type:GraphicsDataType;
	var coordinate_space:GraphicsCoordinateSpace;
	var semantic_type:GraphicsSemanticType;
}

typedef MaterialVertexAttributeUpdate = {
	var ?value:ShaderValue;
	var ?normalize:Bool;
	var ?data_type:GraphicsDataType;
	var ?coordinate_space:GraphicsCoordinateSpace;
	var ?semantic_type:GraphicsSemanticType;
}

typedef ShaderSampler = {
	var name:Hash;
	var type:GraphicsTextureType;
	var u_wrap:GraphicsTextureWrap;
	var v_wrap:GraphicsTextureWrap;
	var min_filter:GraphicsTextureFilter;
	var mag_filter:GraphicsTextureFilter;
	var max_anisotropy:Float;
}

typedef ShaderSamplerUpdate = {
	var ?u_wrap:GraphicsTextureWrap;
	var ?v_wrap:GraphicsTextureWrap;
	var ?min_filter:GraphicsTextureFilter;
	var ?mag_filter:GraphicsTextureFilter;
	var ?max_anisotropy:Float;
}

typedef ShaderConstant = {
	var name:Hash;
	var type:MaterialConstantType;
	/** Present for user constants. **/
	var ?value:ShaderValue;
}

typedef ShaderConstantUpdate = {
	var ?type:MaterialConstantType;
	var ?value:ShaderValue;
}

typedef ShaderValue = EitherType<ShaderScalar, LuaArray<ShaderScalar>>;
typedef ShaderScalar = EitherType<Float, EitherType<Vector3, EitherType<Vector4, Matrix4>>>;

@:native("_G.material")
extern enum abstract MaterialConstantType(Int) {
	@:native('CONSTANT_TYPE_USER') var User;
	@:native('CONSTANT_TYPE_USER_MATRIX4') var UserMatrix4;
	@:native('CONSTANT_TYPE_VIEWPROJ') var ViewProj;
	@:native('CONSTANT_TYPE_WORLD') var World;
	@:native('CONSTANT_TYPE_TEXTURE') var Texture;
	@:native('CONSTANT_TYPE_VIEW') var View;
	@:native('CONSTANT_TYPE_PROJECTION') var Projection;
	@:native('CONSTANT_TYPE_NORMAL') var Normal;
	@:native('CONSTANT_TYPE_WORLDVIEW') var WorldView;
	@:native('CONSTANT_TYPE_WORLDVIEWPROJ') var WorldViewProj;
	@:native('CONSTANT_TYPE_TIME') var Time;
	@:native('CONSTANT_TYPE_WORLD_INVERSE') var WorldInverse;
	@:native('CONSTANT_TYPE_VIEW_INVERSE') var ViewInverse;
	@:native('CONSTANT_TYPE_PROJECTION_INVERSE') var ProjectionInverse;
	@:native('CONSTANT_TYPE_VIEWPROJ_INVERSE') var ViewProjInverse;
	@:native('CONSTANT_TYPE_WORLDVIEW_INVERSE') var WorldViewInverse;
	@:native('CONSTANT_TYPE_WORLDVIEWPROJ_INVERSE') var WorldViewProjInverse;
}
