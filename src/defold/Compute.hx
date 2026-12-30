package defold;

import defold.types.*;
import defold.types.util.LuaArray;
import defold.Resource.ResourceTextureInfo;
import haxe.extern.EitherType;
import defold.Material.ShaderSampler;
import defold.Material.ShaderSamplerUpdate;
import defold.Material.ShaderConstant;
import defold.Material.ShaderConstantUpdate;

/** Runtime inspection and updates of compute resources. **/
@:native("_G.compute")
extern final class Compute {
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
}
