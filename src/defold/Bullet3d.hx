package defold;

import defold.types.*;
import defold.types.util.LuaArray;
import haxe.extern.EitherType;

/** Direct access to the Bullet 3D physics backend. **/
@:native("_G.bullet3d")
extern final class Bullet3d {
	/**
	 * Returns the owning game object id, or null for a body without an owner.
	 * An invalid handle or deleted owner raises a Lua error.
	**/
	@:native('get_gameobject_id')
	static function getGameObjectId(object:EitherType<BtCollisionObject, BtRigidBody>):Null<Hash>;

	/** Returns the current Bullet world, or null if unavailable. **/
	@:native('get_world')
	static function getWorld():Null<BtDiscreteDynamicsWorld>;

	/** Returns the collision object, or null if unavailable. **/
	@:native('get_collision_object')
	static function getCollisionObject(url:HashOrStringOrUrl):Null<BtCollisionObject>;

	/** Returns the rigid body, or null if unavailable. **/
	@:native('get_rigid_body')
	static function getRigidBody(url:HashOrStringOrUrl):Null<BtRigidBody>;

	/** Returns the bundled Bullet version. **/
	@:native('get_version')
	static function getVersion():BulletVersionInfo;
}

@:native("_G.bullet3d.world")
extern final class BtDiscreteDynamicsWorld {
	/** Test whether a world handle is valid. **/
	@:native('is_valid')
	static function isValid(world:BtDiscreteDynamicsWorld):Bool;

	/** Get world gravity. **/
	@:native('get_gravity')
	static function getGravity(world:BtDiscreteDynamicsWorld):Vector3;

	/** Set world gravity. **/
	@:native('set_gravity')
	static function setGravity(world:BtDiscreteDynamicsWorld, gravity:Vector3):Void;

	/** Get the number of collision objects in the world. **/
	@:native('get_collision_object_count')
	static function getCollisionObjectCount(world:BtDiscreteDynamicsWorld):Int;

	/** Returns collision objects in the world. **/
	@:native('get_collision_objects')
	static function getCollisionObjects(world:BtDiscreteDynamicsWorld, ?maxResults:Int):LuaArray<BtCollisionObject>;

	/** Find broadphase AABB overlaps. **/
	@:native('overlap_aabb')
	static function overlapAabb(world:BtDiscreteDynamicsWorld, aabb:BulletAabb, ?filter:BulletQueryFilter, ?maxResults:Int):LuaArray<BtCollisionObject>;

	/** Find collision objects containing a point. **/
	@:native('overlap_point')
	static function overlapPoint(world:BtDiscreteDynamicsWorld, point:Vector3, ?filter:BulletQueryFilter, ?maxResults:Int):LuaArray<BtCollisionObject>;

	/** Find collision objects overlapping a convex shape. **/
	@:native('overlap_shape')
	static function overlapShape(world:BtDiscreteDynamicsWorld, shape:BulletShapeDefinition, ?filter:BulletQueryFilter, ?maxResults:Int):LuaArray<BtCollisionObject>;

	/** Cast a ray using a displacement from the origin. **/
	@:native('cast_ray')
	static function castRay(world:BtDiscreteDynamicsWorld, origin:Vector3, translation:Vector3, ?filter:BulletQueryFilter, ?maxResults:Int):LuaArray<BulletCastResult>;

	/** Cast a ray and return the closest hit using a displacement from the origin. **/
	@:native('cast_ray_closest')
	static function castRayClosest(world:BtDiscreteDynamicsWorld, origin:Vector3, translation:Vector3, ?filter:BulletQueryFilter):Null<BulletCastResult>;

	/** Cast a ray asynchronously using a displacement from the origin. **/
	static inline function castRayAsync(world:BtDiscreteDynamicsWorld, origin:Vector3, translation:Vector3, callback:LuaArray<BulletCastResult> -> Void, ?filter:BulletQueryFilter, ?maxResults:Int):Void {
		castRayAsync_(world, origin, translation, (self, hits) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(hits);
			untyped __lua__('_G._hxdefold_self_ = nil');
		}, filter, maxResults);
	}

	@:native('cast_ray_async')
	private static function castRayAsync_(world:BtDiscreteDynamicsWorld, origin:Vector3, translation:Vector3, callback:(Any, LuaArray<BulletCastResult>) -> Void, ?filter:BulletQueryFilter, ?maxResults:Int):Void;

	/** Cast a convex shape using the supplied translation. **/
	@:native('cast_shape')
	static function castShape(world:BtDiscreteDynamicsWorld, shape:BulletShapeDefinition, translation:Vector3, ?filter:BulletQueryFilter, ?maxResults:Int):LuaArray<BulletCastResult>;

	/** Cast a convex shape and return the closest hit using the supplied translation. **/
	@:native('cast_shape_closest')
	static function castShapeClosest(world:BtDiscreteDynamicsWorld, shape:BulletShapeDefinition, translation:Vector3, ?filter:BulletQueryFilter):Null<BulletCastResult>;

	/** Cast a convex shape asynchronously using the supplied translation. **/
	static inline function castShapeAsync(world:BtDiscreteDynamicsWorld, shape:BulletShapeDefinition, translation:Vector3, callback:LuaArray<BulletCastResult> -> Void, ?filter:BulletQueryFilter, ?maxResults:Int):Void {
		castShapeAsync_(world, shape, translation, (self, hits) -> {
			untyped __lua__('_G._hxdefold_self_ = {0}', self);
			callback(hits);
			untyped __lua__('_G._hxdefold_self_ = nil');
		}, filter, maxResults);
	}

	@:native('cast_shape_async')
	private static function castShapeAsync_(world:BtDiscreteDynamicsWorld, shape:BulletShapeDefinition, translation:Vector3, callback:(Any, LuaArray<BulletCastResult>) -> Void, ?filter:BulletQueryFilter, ?maxResults:Int):Void;

	/** Test one collision object against the world. **/
	@:native('contact_test')
	static function contactTest(world:BtDiscreteDynamicsWorld, object:BtCollisionObject, ?filter:BulletQueryFilter, ?maxResults:Int):LuaArray<BulletContactResult>;

	/** Test a collision-object pair. **/
	@:native('contact_pair_test')
	static function contactPairTest(world:BtDiscreteDynamicsWorld, objectA:BtCollisionObject, objectB:BtCollisionObject, ?maxResults:Int):LuaArray<BulletContactResult>;
}

@:native("_G.bullet3d.collision_object")
extern final class BtCollisionObject {
	/** Test whether a collision object handle is valid. **/
	@:native('is_valid')
	static function isValid(object:BtCollisionObject):Bool;

	/** Get the world transform. **/
	@:native('get_world_transform')
	static function getWorldTransform(object:BtCollisionObject):BulletTransform;

	/** Set the world transform. **/
	@:native('set_world_transform')
	static function setWorldTransform(object:BtCollisionObject, position:Vector3, rotation:Quaternion):Void;

	/** Get the world position. **/
	@:native('get_position')
	static function getPosition(object:BtCollisionObject):Vector3;

	/** Set the world position. **/
	@:native('set_position')
	static function setPosition(object:BtCollisionObject, position:Vector3):Void;

	/** Get the world rotation. **/
	@:native('get_rotation')
	static function getRotation(object:BtCollisionObject):Quaternion;

	/** Set the world rotation. **/
	@:native('set_rotation')
	static function setRotation(object:BtCollisionObject, rotation:Quaternion):Void;

	/** Get the activation state. **/
	@:native('get_activation_state')
	static function getActivationState(object:BtCollisionObject):BulletActivationState;

	/** Set the activation state. **/
	@:native('set_activation_state')
	static function setActivationState(object:BtCollisionObject, state:BulletActivationState):Void;

	/** Force the activation state. **/
	@:native('force_activation_state')
	static function forceActivationState(object:BtCollisionObject, state:BulletActivationState):Void;

	/** Activate a collision object. **/
	static function activate(object:BtCollisionObject, ?force:Bool):Void;

	/** Test whether a collision object is active. **/
	@:native('is_active')
	static function isActive(object:BtCollisionObject):Bool;

	/** Test whether a collision object is awake. **/
	@:native('is_awake')
	static function isAwake(object:BtCollisionObject):Bool;

	/** Set whether a collision object is awake. **/
	@:native('set_awake')
	static function setAwake(object:BtCollisionObject, awake:Bool):Void;

	/** Get deactivation time. **/
	@:native('get_deactivation_time')
	static function getDeactivationTime(object:BtCollisionObject):Float;

	/** Set deactivation time. **/
	@:native('set_deactivation_time')
	static function setDeactivationTime(object:BtCollisionObject, seconds:Float):Void;

	/** Get friction. **/
	@:native('get_friction')
	static function getFriction(object:BtCollisionObject):Float;

	/** Set friction. **/
	@:native('set_friction')
	static function setFriction(object:BtCollisionObject, friction:Float):Void;

	/** Get restitution. **/
	@:native('get_restitution')
	static function getRestitution(object:BtCollisionObject):Float;

	/** Set restitution. **/
	@:native('set_restitution')
	static function setRestitution(object:BtCollisionObject, restitution:Float):Void;

	/** Get the contact processing threshold. **/
	@:native('get_contact_processing_threshold')
	static function getContactProcessingThreshold(object:BtCollisionObject):Float;

	/** Set the contact processing threshold. **/
	@:native('set_contact_processing_threshold')
	static function setContactProcessingThreshold(object:BtCollisionObject, threshold:Float):Void;

	/** Get the CCD swept sphere radius. **/
	@:native('get_ccd_swept_sphere_radius')
	static function getCcdSweptSphereRadius(object:BtCollisionObject):Float;

	/** Set the CCD swept sphere radius. **/
	@:native('set_ccd_swept_sphere_radius')
	static function setCcdSweptSphereRadius(object:BtCollisionObject, radius:Float):Void;

	/** Get the CCD motion threshold. **/
	@:native('get_ccd_motion_threshold')
	static function getCcdMotionThreshold(object:BtCollisionObject):Float;

	/** Set the CCD motion threshold. **/
	@:native('set_ccd_motion_threshold')
	static function setCcdMotionThreshold(object:BtCollisionObject, threshold:Float):Void;

	/** Get collision flags. **/
	@:native('get_collision_flags')
	static function getCollisionFlags(object:BtCollisionObject):Int;

	/** Get the collision filter group. **/
	@:native('get_collision_filter_group')
	static function getCollisionFilterGroup(object:BtCollisionObject):Int;

	/** Get the collision filter mask. **/
	@:native('get_collision_filter_mask')
	static function getCollisionFilterMask(object:BtCollisionObject):Int;

	/** Test a collision flag. **/
	@:native('has_collision_flag')
	static function hasCollisionFlag(object:BtCollisionObject, flag:Int):Bool;

	/** Get the Bullet collision object type. **/
	@:native('get_internal_type')
	static function getInternalType(object:BtCollisionObject):BulletInternalType;

	/** Test whether the object is static. **/
	@:native('is_static')
	static function isStatic(object:BtCollisionObject):Bool;

	/** Test whether the object is kinematic. **/
	@:native('is_kinematic')
	static function isKinematic(object:BtCollisionObject):Bool;

	/** Test whether the object is static or kinematic. **/
	@:native('is_static_or_kinematic')
	static function isStaticOrKinematic(object:BtCollisionObject):Bool;

	/** Test whether the object responds to contacts. **/
	@:native('has_contact_response')
	static function hasContactResponse(object:BtCollisionObject):Bool;

	/** Test whether the object is a rigid body. **/
	@:native('is_rigid_body')
	static function isRigidBody(object:BtCollisionObject):Bool;

	/** Test whether the object is a ghost trigger. **/
	@:native('is_ghost_object')
	static function isGhostObject(object:BtCollisionObject):Bool;

	/** Get the number of shapes attached to a collision object. **/
	@:native('get_shape_count')
	static function getShapeCount(object:BtCollisionObject):Int;

	/** Returns the shape at the given one-based index. **/
	@:native('get_shape')
	static function getShape(object:BtCollisionObject, shapeIndex:Int):BtCollisionShape;

	/** Returns the collision shapes. **/
	@:native('get_shapes')
	static function getShapes(object:BtCollisionObject):LuaArray<BtCollisionShape>;
}

@:native("_G.bullet3d.rigid_body")
extern final class BtRigidBody {
	/** Test whether a handle refers to a valid rigid body. **/
	@:native('is_valid')
	static function isValid(body:BtRigidBody):Bool;

	/** Get the body's world. **/
	@:native('get_world')
	static function getWorld(body:BtRigidBody):BtDiscreteDynamicsWorld;

	/** Get mass. **/
	@:native('get_mass')
	static function getMass(body:BtRigidBody):Float;

	/** Get inverse mass. **/
	@:native('get_inverse_mass')
	static function getInverseMass(body:BtRigidBody):Float;

	/** Set mass and calculate local inertia. **/
	@:native('set_mass')
	static function setMass(body:BtRigidBody, mass:Float):Void;

	/** Get local inertia. **/
	@:native('get_local_inertia')
	static function getLocalInertia(body:BtRigidBody):Vector3;

	/** Set explicit mass properties. **/
	@:native('set_mass_properties')
	static function setMassProperties(body:BtRigidBody, mass:Float, localInertia:Vector3):Void;

	/** Get linear velocity. **/
	@:native('get_linear_velocity')
	static function getLinearVelocity(body:BtRigidBody):Vector3;

	/** Set linear velocity. **/
	@:native('set_linear_velocity')
	static function setLinearVelocity(body:BtRigidBody, velocity:Vector3):Void;

	/** Get angular velocity. **/
	@:native('get_angular_velocity')
	static function getAngularVelocity(body:BtRigidBody):Vector3;

	/** Set angular velocity. **/
	@:native('set_angular_velocity')
	static function setAngularVelocity(body:BtRigidBody, velocity:Vector3):Void;

	/** Get linear and angular damping. **/
	@:native('get_damping')
	static function getDamping(body:BtRigidBody):BulletDamping;

	/** Set linear and angular damping. **/
	@:native('set_damping')
	static function setDamping(body:BtRigidBody, linear:Float, angular:Float):Void;

	/** Get linear damping. **/
	@:native('get_linear_damping')
	static function getLinearDamping(body:BtRigidBody):Float;

	/** Set linear damping. **/
	@:native('set_linear_damping')
	static function setLinearDamping(body:BtRigidBody, damping:Float):Void;

	/** Get angular damping. **/
	@:native('get_angular_damping')
	static function getAngularDamping(body:BtRigidBody):Float;

	/** Set angular damping. **/
	@:native('set_angular_damping')
	static function setAngularDamping(body:BtRigidBody, damping:Float):Void;

	/** Get the linear factor. **/
	@:native('get_linear_factor')
	static function getLinearFactor(body:BtRigidBody):Vector3;

	/** Set the linear factor. **/
	@:native('set_linear_factor')
	static function setLinearFactor(body:BtRigidBody, factor:Vector3):Void;

	/** Get the angular factor. **/
	@:native('get_angular_factor')
	static function getAngularFactor(body:BtRigidBody):Vector3;

	/** Set the angular factor. **/
	@:native('set_angular_factor')
	static function setAngularFactor(body:BtRigidBody, factor:Vector3):Void;

	/** Get body gravity. **/
	@:native('get_gravity')
	static function getGravity(body:BtRigidBody):Vector3;

	/** Set body gravity. **/
	@:native('set_gravity')
	static function setGravity(body:BtRigidBody, gravity:Vector3):Void;

	/** Get rigid body flags. **/
	@:native('get_flags')
	static function getFlags(body:BtRigidBody):Int;

	/** Set rigid body flags. **/
	@:native('set_flags')
	static function setFlags(body:BtRigidBody, flags:Int):Void;

	/** Test a rigid body flag. **/
	@:native('has_flag')
	static function hasFlag(body:BtRigidBody, flag:Int):Bool;

	/** Get the linear sleeping threshold. **/
	@:native('get_linear_sleeping_threshold')
	static function getLinearSleepingThreshold(body:BtRigidBody):Float;

	/** Get the angular sleeping threshold. **/
	@:native('get_angular_sleeping_threshold')
	static function getAngularSleepingThreshold(body:BtRigidBody):Float;

	/** Set the sleeping thresholds. **/
	@:native('set_sleeping_thresholds')
	static function setSleepingThresholds(body:BtRigidBody, linear:Float, angular:Float):Void;

	/** Get total accumulated force. **/
	@:native('get_total_force')
	static function getTotalForce(body:BtRigidBody):Vector3;

	/** Get total accumulated torque. **/
	@:native('get_total_torque')
	static function getTotalTorque(body:BtRigidBody):Vector3;

	/** Get the center-of-mass world position. **/
	@:native('get_center_of_mass_position')
	static function getCenterOfMassPosition(body:BtRigidBody):Vector3;

	/** Apply a force at the center of mass. **/
	@:native('apply_central_force')
	static function applyCentralForce(body:BtRigidBody, force:Vector3):Void;

	/** Apply a force at a world-space position. **/
	@:native('apply_force')
	static function applyForce(body:BtRigidBody, force:Vector3, worldPosition:Vector3):Void;

	/** Apply a force at a center-of-mass-relative position. **/
	@:native('apply_force_at_relative_position')
	static function applyForceAtRelativePosition(body:BtRigidBody, force:Vector3, relativePosition:Vector3):Void;

	/** Apply torque. **/
	@:native('apply_torque')
	static function applyTorque(body:BtRigidBody, torque:Vector3):Void;

	/** Apply an impulse at the center of mass. **/
	@:native('apply_central_impulse')
	static function applyCentralImpulse(body:BtRigidBody, impulse:Vector3):Void;

	/** Apply a linear impulse at a world-space position. **/
	@:native('apply_linear_impulse')
	static function applyLinearImpulse(body:BtRigidBody, impulse:Vector3, worldPosition:Vector3):Void;

	/** Apply an impulse at a relative position. **/
	@:native('apply_impulse')
	static function applyImpulse(body:BtRigidBody, impulse:Vector3, relativePosition:Vector3):Void;

	/** Apply a torque impulse. **/
	@:native('apply_torque_impulse')
	static function applyTorqueImpulse(body:BtRigidBody, impulse:Vector3):Void;

	/** Clear accumulated force and torque. **/
	@:native('clear_forces')
	static function clearForces(body:BtRigidBody):Void;

	/** Get velocity at a center-of-mass-relative point. **/
	@:native('get_velocity_in_local_point')
	static function getVelocityInLocalPoint(body:BtRigidBody, relativePosition:Vector3):Vector3;

	/** Get velocity at a world-space point. **/
	@:native('get_linear_velocity_from_world_point')
	static function getLinearVelocityFromWorldPoint(body:BtRigidBody, worldPoint:Vector3):Vector3;

	/** Get velocity at a body-local point. **/
	@:native('get_linear_velocity_from_local_point')
	static function getLinearVelocityFromLocalPoint(body:BtRigidBody, localPoint:Vector3):Vector3;

	/** Returns world-space bounds. **/
	@:native('compute_aabb')
	static function computeAabb(body:BtRigidBody):BulletAabb;
}

@:native("_G.bullet3d.shape")
extern final class BtCollisionShape {
	/** Test whether a shape handle and its owner still exist. **/
	@:native('is_valid')
	static function isValid(shape:BtCollisionShape):Bool;

	/** Returns the owning collision object. **/
	@:native('get_collision_object')
	static function getCollisionObject(shape:BtCollisionShape):BtCollisionObject;

	/** Get the one-based child index. **/
	@:native('get_index')
	static function getIndex(shape:BtCollisionShape):Int;

	/** Get the normalized Defold shape type. **/
	@:native('get_type')
	static function getType(shape:BtCollisionShape):BulletShapeType;

	/** Returns the shape geometry. **/
	@:native('get_shape')
	static function getShape(shape:BtCollisionShape):BulletShapeDefinition;

	/** Set shape geometry data. **/
	@:native('set_shape')
	static function setShape(shape:BtCollisionShape, data:BulletShapeDefinition):Void;

	/** Get a compound child's local transform. **/
	@:native('get_local_transform')
	static function getLocalTransform(shape:BtCollisionShape):BulletTransform;

	/** Set a compound child's local transform. **/
	@:native('set_local_transform')
	static function setLocalTransform(shape:BtCollisionShape, position:Vector3, rotation:Quaternion):Void;
}

@:native("_G.bullet3d.constraint")
extern final class BtTypedConstraint {
	/** Create a point-to-point constraint. Pass null for bodyB to anchor to the world. **/
	@:native('create_point_to_point')
	static function createPointToPoint(bodyA:BtRigidBody, bodyB:Null<BtRigidBody>, params:BulletPointToPointParams):BtTypedConstraint;

	/** Create a hinge constraint. Pass null for bodyB to anchor to the world. **/
	@:native('create_hinge')
	static function createHinge(bodyA:BtRigidBody, bodyB:Null<BtRigidBody>, params:BulletHingeParams):BtTypedConstraint;

	/** Create a cone-twist constraint. Pass null for bodyB to anchor to the world. **/
	@:native('create_cone_twist')
	static function createConeTwist(bodyA:BtRigidBody, bodyB:Null<BtRigidBody>, params:BulletConeTwistParams):BtTypedConstraint;

	/** Create a generic six-degree-of-freedom constraint. Pass null for bodyB to anchor to the world. **/
	@:native('create_generic_6dof')
	static function createGeneric6Dof(bodyA:BtRigidBody, bodyB:Null<BtRigidBody>, params:BulletGeneric6DofParams):BtTypedConstraint;

	/** Create a generic spring six-degree-of-freedom constraint. **/
	@:native('create_generic_6dof_spring')
	static function createGeneric6DofSpring(bodyA:BtRigidBody, bodyB:BtRigidBody, params:BulletGeneric6DofSpringParams):BtTypedConstraint;

	/** Create a slider constraint. Pass null for bodyB to anchor to the world. **/
	@:native('create_slider')
	static function createSlider(bodyA:BtRigidBody, bodyB:Null<BtRigidBody>, params:BulletSliderParams):BtTypedConstraint;

	/** Create a universal constraint. **/
	@:native('create_universal')
	static function createUniversal(bodyA:BtRigidBody, bodyB:BtRigidBody, params:BulletAnchorAxesParams):BtTypedConstraint;

	/** Create a hinge2 constraint. **/
	@:native('create_hinge2')
	static function createHinge2(bodyA:BtRigidBody, bodyB:BtRigidBody, params:BulletAnchorAxesParams):BtTypedConstraint;

	/** Test whether a constraint handle is valid. **/
	@:native('is_valid')
	static function isValid(constraint:BtTypedConstraint):Bool;

	/** Test whether a constraint is active in its world. **/
	@:native('is_active')
	static function isActive(constraint:BtTypedConstraint):Bool;

	/** Destroy a constraint. **/
	static function destroy(constraint:BtTypedConstraint):Void;

	/** Get the constraint type. **/
	@:native('get_type')
	static function getType(constraint:BtTypedConstraint):BulletConstraintType;

	/** Get the constraint type name. **/
	@:native('get_type_name')
	static function getTypeName(constraint:BtTypedConstraint):String;

	/** Get the first linked body. **/
	@:native('get_body_a')
	static function getBodyA(constraint:BtTypedConstraint):BtRigidBody;

	/** Get the second linked body. **/
	@:native('get_body_b')
	static function getBodyB(constraint:BtTypedConstraint):Null<BtRigidBody>;

	/** Get the owning world. **/
	@:native('get_world')
	static function getWorld(constraint:BtTypedConstraint):BtDiscreteDynamicsWorld;

	/** Get whether connected bodies can collide. **/
	@:native('get_collide_connected')
	static function getCollideConnected(constraint:BtTypedConstraint):Bool;

	/** Get point-to-point pivots. **/
	@:native('get_pivots')
	static function getPivots(constraint:BtTypedConstraint):BulletPivots;

	/** Set point-to-point pivots. **/
	@:native('set_pivots')
	static function setPivots(constraint:BtTypedConstraint, pivotA:Vector3, pivotB:Vector3):Void;

	/** Get local frame A. **/
	@:native('get_frame_a')
	static function getFrameA(constraint:BtTypedConstraint):BulletTransform;

	/** Get local frame B. **/
	@:native('get_frame_b')
	static function getFrameB(constraint:BtTypedConstraint):BulletTransform;

	/** Set local frame A. **/
	@:native('set_frame_a')
	static function setFrameA(constraint:BtTypedConstraint, position:Vector3, rotation:Quaternion):Void;

	/** Set local frame B. **/
	@:native('set_frame_b')
	static function setFrameB(constraint:BtTypedConstraint, position:Vector3, rotation:Quaternion):Void;

	/** Test angular-only mode. **/
	@:native('is_angular_only')
	static function isAngularOnly(constraint:BtTypedConstraint):Bool;

	/** Set angular-only mode. **/
	@:native('set_angular_only')
	static function setAngularOnly(constraint:BtTypedConstraint, angularOnly:Bool):Void;

	/** Get the current hinge angle. **/
	@:native('get_hinge_angle')
	static function getHingeAngle(constraint:BtTypedConstraint):Float;

	/** Get hinge angular limits. **/
	@:native('get_hinge_limits')
	static function getHingeLimits(constraint:BtTypedConstraint):BulletLimits;

	/** Set hinge angular limits. **/
	@:native('set_hinge_limits')
	static function setHingeLimits(constraint:BtTypedConstraint, lower:Float, upper:Float, ?bias:Null<Float>, ?relaxation:Null<Float>):Void;

	/** Get hinge motor settings. **/
	@:native('get_hinge_motor')
	static function getHingeMotor(constraint:BtTypedConstraint):BulletHingeMotor;

	/** Set hinge motor settings. **/
	@:native('set_hinge_motor')
	static function setHingeMotor(constraint:BtTypedConstraint, enabled:Bool, targetVelocity:Float, maxImpulse:Float):Void;

	/** Set a hinge motor angle target. **/
	@:native('set_hinge_motor_target')
	static function setHingeMotorTarget(constraint:BtTypedConstraint, targetAngle:Float, timeStep:Float):Void;

	/** Set the one-body hinge axis. **/
	@:native('set_hinge_axis')
	static function setHingeAxis(constraint:BtTypedConstraint, axis:Vector3):Void;

	/** Get cone-twist angular spans. **/
	@:native('get_cone_twist_limits')
	static function getConeTwistLimits(constraint:BtTypedConstraint):BulletConeTwistLimits;

	/** Set cone-twist angular spans. **/
	@:native('set_cone_twist_limits')
	static function setConeTwistLimits(constraint:BtTypedConstraint, swingSpan1:Float, swingSpan2:Float, twistSpan:Float, ?softness:Null<Float>, ?bias:Null<Float>, ?relaxation:Null<Float>):Void;

	/** Get the current cone-twist twist angle. **/
	@:native('get_twist_angle')
	static function getTwistAngle(constraint:BtTypedConstraint):Float;

	/** Test whether a cone-twist is past its swing limit. **/
	@:native('is_past_swing_limit')
	static function isPastSwingLimit(constraint:BtTypedConstraint):Bool;

	/** Enable or disable the cone-twist motor. **/
	@:native('enable_cone_twist_motor')
	static function enableConeTwistMotor(constraint:BtTypedConstraint, enabled:Bool):Void;

	/** Set the cone-twist motor target. **/
	@:native('set_cone_twist_motor_target')
	static function setConeTwistMotorTarget(constraint:BtTypedConstraint, target:Quaternion, ?constraintSpace:Null<Bool>):Void;

	/** Get a 6-DOF axis limit. **/
	@:native('get_limit')
	static function getLimit(constraint:BtTypedConstraint, axis:Int):BulletLimits;

	/** Set a 6-DOF axis limit. **/
	@:native('set_limit')
	static function setLimit(constraint:BtTypedConstraint, axis:Int, lower:Float, upper:Float):Void;

	/** Test whether a 6-DOF axis is limited. **/
	@:native('is_limited')
	static function isLimited(constraint:BtTypedConstraint, axis:Int):Bool;

	/** Get a current 6-DOF angular axis. **/
	@:native('get_6dof_axis')
	static function get6DofAxis(constraint:BtTypedConstraint, axis:Int):Vector3;

	/** Get a current 6-DOF angle. **/
	@:native('get_6dof_angle')
	static function get6DofAngle(constraint:BtTypedConstraint, axis:Int):Float;

	/** Get a current 6-DOF linear position. **/
	@:native('get_6dof_position')
	static function get6DofPosition(constraint:BtTypedConstraint, axis:Int):Float;

	/** Get 6-DOF motor settings. **/
	@:native('get_6dof_motor')
	static function get6DofMotor(constraint:BtTypedConstraint, axis:Int):BulletSixDofMotor;

	/** Set 6-DOF motor settings. **/
	@:native('set_6dof_motor')
	static function set6DofMotor(constraint:BtTypedConstraint, axis:Int, enabled:Bool, targetVelocity:Float, maxForce:Float, ?bounce:Null<Float>):Void;

	/** Enable or disable a spring axis. **/
	@:native('enable_spring')
	static function enableSpring(constraint:BtTypedConstraint, axis:Int, enabled:Bool):Void;

	/** Set spring stiffness. **/
	@:native('set_spring_stiffness')
	static function setSpringStiffness(constraint:BtTypedConstraint, axis:Int, stiffness:Float):Void;

	/** Set spring damping. **/
	@:native('set_spring_damping')
	static function setSpringDamping(constraint:BtTypedConstraint, axis:Int, damping:Float):Void;

	/** Set spring equilibrium points. **/
	@:native('set_spring_equilibrium_point')
	static function setSpringEquilibriumPoint(constraint:BtTypedConstraint, ?axis:Null<Int>, ?value:Null<Float>):Void;

	/** Get slider limits. **/
	@:native('get_slider_limits')
	static function getSliderLimits(constraint:BtTypedConstraint):BulletSliderLimits;

	/** Set slider limits. **/
	@:native('set_slider_limits')
	static function setSliderLimits(constraint:BtTypedConstraint, lowerLinear:Float, upperLinear:Float, lowerAngular:Float, upperAngular:Float):Void;

	/** Get the current slider position. **/
	@:native('get_slider_position')
	static function getSliderPosition(constraint:BtTypedConstraint):Float;

	/** Get slider motor settings. **/
	@:native('get_slider_motor')
	static function getSliderMotor(constraint:BtTypedConstraint, motor:String):BulletSliderMotor;

	/** Set slider motor settings. **/
	@:native('set_slider_motor')
	static function setSliderMotor(constraint:BtTypedConstraint, motor:String, enabled:Bool, targetVelocity:Float, maxForce:Float):Void;

	/** Get the slider linear reference-frame choice. **/
	@:native('get_use_linear_reference_frame_a')
	static function getUseLinearReferenceFrameA(constraint:BtTypedConstraint):Bool;

	/** Get universal or hinge2 anchors. **/
	@:native('get_anchors')
	static function getAnchors(constraint:BtTypedConstraint):BulletAnchors;

	/** Get universal or hinge2 axes. **/
	@:native('get_axes')
	static function getAxes(constraint:BtTypedConstraint):BulletAxes;

	/** Get universal or hinge2 angles. **/
	@:native('get_angles')
	static function getAngles(constraint:BtTypedConstraint):BulletAngles;
}

typedef BulletVersionInfo = {
	var version:String;
	var number:Int;
	var major:Int;
	var minor:Int;
}

typedef BulletAabb = {
	var lower:Vector3;
	var upper:Vector3;
}

typedef BulletQueryFilter = {
	var ?category_bits:Int;
	var ?mask_bits:Int;
	var ?include_triggers:Bool;
	var ?ignore:EitherType<BtCollisionObject, LuaArray<BtCollisionObject>>;
	var ?report_initial_overlaps:Bool;
}

typedef BulletCastResult = {
	var object:BtCollisionObject;
	var point:Vector3;
	var normal:Vector3;
	var fraction:Float;
	var ?shape_index:Int;
	var initial_overlap:Bool;
	var inside:Bool;
}

typedef BulletContactResult = {
	var object_a:BtCollisionObject;
	var object_b:BtCollisionObject;
	var position_a:Vector3;
	var position_b:Vector3;
	var normal_on_b:Vector3;
	var distance:Float;
}

@:native("_G.bullet3d.collision_object")
extern enum abstract BulletActivationState(Int) to Int {
	@:native('ACTIVE_TAG') var ActiveTag;
	@:native('ISLAND_SLEEPING') var IslandSleeping;
	@:native('WANTS_DEACTIVATION') var WantsDeactivation;
	@:native('DISABLE_DEACTIVATION') var DisableDeactivation;
	@:native('DISABLE_SIMULATION') var DisableSimulation;
}

@:native("_G.bullet3d.collision_object")
extern enum abstract BulletCollisionFlag(Int) to Int {
	@:native('CF_DYNAMIC_OBJECT') var DynamicObject;
	@:native('CF_STATIC_OBJECT') var StaticObject;
	@:native('CF_KINEMATIC_OBJECT') var KinematicObject;
	@:native('CF_NO_CONTACT_RESPONSE') var NoContactResponse;
	@:native('CF_CUSTOM_MATERIAL_CALLBACK') var CustomMaterialCallback;
	@:native('CF_CHARACTER_OBJECT') var CharacterObject;
	@:native('CF_DISABLE_VISUALIZE_OBJECT') var DisableVisualizeObject;
	@:native('CF_DISABLE_SPU_COLLISION_PROCESSING') var DisableSpuCollisionProcessing;
}

@:native("_G.bullet3d.collision_object")
extern enum abstract BulletInternalType(Int) to Int {
	@:native('CO_COLLISION_OBJECT') var CollisionObject;
	@:native('CO_RIGID_BODY') var RigidBody;
	@:native('CO_GHOST_OBJECT') var GhostObject;
	@:native('CO_SOFT_BODY') var SoftBody;
	@:native('CO_HF_FLUID') var HfFluid;
}

@:multiReturn extern final class BulletTransform {
	var position:Vector3;
	var rotation:Quaternion;
}

@:native("_G.bullet3d.rigid_body")
extern enum abstract BulletRigidBodyFlag(Int) to Int {
	@:native('BT_DISABLE_WORLD_GRAVITY') var DisableWorldGravity;
	@:native('BT_ENABLE_GYROSCOPIC_FORCE_EXPLICIT') var EnableGyroscopicForceExplicit;
	@:native('BT_ENABLE_GYROSCOPIC_FORCE_IMPLICIT_WORLD') var EnableGyroscopicForceImplicitWorld;
	@:native('BT_ENABLE_GYROSCOPIC_FORCE_IMPLICIT_BODY') var EnableGyroscopicForceImplicitBody;
}

@:multiReturn extern final class BulletDamping {
	var linear:Float;
	var angular:Float;
}

@:native("_G.bullet3d.shape")
extern enum abstract BulletShapeType(Int) to Int {
	@:native('SHAPE_TYPE_BOX') var Box;
	@:native('SHAPE_TYPE_CAPSULE') var Capsule;
	@:native('SHAPE_TYPE_HULL') var Hull;
	@:native('SHAPE_TYPE_MESH') var Mesh;
	@:native('SHAPE_TYPE_SPHERE') var Sphere;
}

@:native("_G.bullet3d.constraint")
extern enum abstract BulletConstraintType(Int) to Int {
	@:native('CONSTRAINT_TYPE_CONE_TWIST') var ConeTwist;
	@:native('CONSTRAINT_TYPE_GENERIC_6DOF') var Generic6Dof;
	@:native('CONSTRAINT_TYPE_GENERIC_6DOF_SPRING') var Generic6DofSpring;
	@:native('CONSTRAINT_TYPE_HINGE') var Hinge;
	@:native('CONSTRAINT_TYPE_HINGE2') var Hinge2;
	@:native('CONSTRAINT_TYPE_POINT_TO_POINT') var PointToPoint;
	@:native('CONSTRAINT_TYPE_SLIDER') var Slider;
	@:native('CONSTRAINT_TYPE_UNIVERSAL') var Universal;
}

typedef BulletPointToPointParams = {
	var pivot_a:Vector3;
	var ?pivot_b:Vector3;
	var ?collide_connected:Bool;
}

typedef BulletHingeParams = {
	var frame_a_position:Vector3;
	var frame_a_rotation:Quaternion;
	var ?frame_b_position:Vector3;
	var ?frame_b_rotation:Quaternion;
	var ?use_reference_frame_a:Bool;
	var ?angular_only:Bool;
	var ?collide_connected:Bool;
}

typedef BulletConeTwistParams = {
	var frame_a_position:Vector3;
	var frame_a_rotation:Quaternion;
	var ?frame_b_position:Vector3;
	var ?frame_b_rotation:Quaternion;
	var ?angular_only:Bool;
	var ?collide_connected:Bool;
}

typedef BulletGeneric6DofParams = {
	var frame_a_position:Vector3;
	var frame_a_rotation:Quaternion;
	var ?frame_b_position:Vector3;
	var ?frame_b_rotation:Quaternion;
	var ?collide_connected:Bool;
}

typedef BulletGeneric6DofSpringParams = {
	var frame_a_position:Vector3;
	var frame_a_rotation:Quaternion;
	var frame_b_position:Vector3;
	var frame_b_rotation:Quaternion;
	var ?collide_connected:Bool;
}

typedef BulletSliderParams = {
	var frame_a_position:Vector3;
	var frame_a_rotation:Quaternion;
	var ?frame_b_position:Vector3;
	var ?frame_b_rotation:Quaternion;
	var ?use_linear_reference_frame_a:Bool;
	var ?collide_connected:Bool;
}

typedef BulletAnchorAxesParams = {
	var anchor:Vector3;
	var axis1:Vector3;
	var axis2:Vector3;
	var ?collide_connected:Bool;
}

@:multiReturn extern final class BulletPivots {
	var pivotA:Vector3;
	var pivotB:Vector3;
}

@:multiReturn extern final class BulletLimits {
	var lower:Float;
	var upper:Float;
}

@:multiReturn extern final class BulletHingeMotor {
	var enabled:Bool;
	var targetVelocity:Float;
	var maxImpulse:Float;
}

@:multiReturn extern final class BulletConeTwistLimits {
	var swingSpan1:Float;
	var swingSpan2:Float;
	var twistSpan:Float;
}

@:multiReturn extern final class BulletSixDofMotor {
	var enabled:Bool;
	var targetVelocity:Float;
	var maxForce:Float;
	var bounce:Float;
}

@:multiReturn extern final class BulletSliderLimits {
	var lowerLinear:Float;
	var upperLinear:Float;
	var lowerAngular:Float;
	var upperAngular:Float;
}

@:multiReturn extern final class BulletSliderMotor {
	var enabled:Bool;
	var targetVelocity:Float;
	var maxForce:Float;
}

@:multiReturn extern final class BulletAnchors {
	var anchorA:Vector3;
	var anchorB:Vector3;
}

@:multiReturn extern final class BulletAxes {
	var axis1:Vector3;
	var axis2:Vector3;
}

@:multiReturn extern final class BulletAngles {
	var angle1:Float;
	var angle2:Float;
}

/** Shape geometry for collision objects and convex queries. **/
typedef BulletShapeDefinition = {
	var type:BulletShapeType;
	var ?diameter:Float;
	var ?dimensions:Vector3;
	var ?height:Float;
	var ?vertices:LuaArray<Vector3>;
	var ?position:Vector3;
	var ?rotation:Quaternion;
	var ?target_rotation:Quaternion;
}
