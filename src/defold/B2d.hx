package defold;

import defold.types.util.LuaArray;
import defold.types.Hash;
import defold.types.HashOrStringOrUrl;
import defold.types.Vector3;

/** *
 * Functions for interacting with Box2D.
**/
@:native("_G.b2d")
extern class B2d {
	/**
	 * Returns the owning game object id, or null for a body without an owner.
	 * An invalid handle or deleted owner raises a Lua error.
	**/
	@:native('get_gameobject_id')
	static function getGameObjectId(body:B2Body):Null<Hash>;

	/** Returns the version of the active Box2D backend. **/
	@:native('get_version')
	static function getVersion():B2Version;

	/**
	 * Get the Box2D body from a collision object
	 *
	 * @param url The url to the game object collision component.
	 * @return The body if successful. Otherwise `Null`.
	**/
	@:native('get_body')
	static function getBody(url:HashOrStringOrUrl):Null<B2Body>;

	/**
	 *	Get the Box2D world from the current collection.
	 *
	 *  @return The world if successful. Otherwise `Null`.
	**/
	@:native('get_world')
	static function getWorld():Null<B2World>;
}


/** *
 * Box2D body types
**/
@:native("_G.b2d.body")
extern enum abstract B2BodyType(Int) {
	/**
	 * Static bodies do not move
	**/
	@:native('BODY_TYPE_STATIC')
	var Static;

	/**
	 * Kinematic bodies are not subject to forces but can move with a linear velocity
	**/
	@:native('BODY_TYPE_KINEMATIC')
	var Kinematic;

	/**
	 * Dynamic bodies are fully simulated
	**/
	@:native('BODY_TYPE_DYNAMIC')
	var Dynamic;
}

@:native("_G.b2d.body")
extern class B2Body {
	/** Box2D v3. Apply a linear impulse to the center of mass. **/
	@:native('apply_linear_impulse_to_center')
	static function applyLinearImpulseToCenter(body:B2Body, impulse:Vector3):Void;

	/** Box2D v3. Compute the world AABB of all body shapes. **/
	@:native('compute_aabb')
	static function computeAabb(body:B2Body):B2Aabb;

	/** Box2D v3. Create a chain and attach its segment shapes to this body. **/
	@:native('create_chain')
	static function createChain(body:B2Body, definition:B2ChainDefinition):B2ChainResult;

	/** Box2D v2. Creates a fixture and returns its information and index. **/
	@:native('create_fixture')
	static function createFixture(body:B2Body, definition:B2FixtureDefinition):B2FixtureInfo;

	/** Box2D v3. Creates a shape and returns its information and handle. **/
	@:native('create_shape')
	@:overload(function(body:B2Body, definition:B2InlineShapeDefinition):B2ShapeInfo {})
	static function createShape(body:B2Body, definition:B2ShapeDefinition):B2ShapeInfo;

	/** Box2D v2. Destroy a fixture from a body. **/
	@:native('destroy_fixture')
	static function destroyFixture(body:B2Body, fixtureIndex:Int):Void;

	/** Box2D v3. Destroys the shape at the given one-based index. **/
	@:native('destroy_shape')
	static function destroyShape(body:B2Body, shapeIndex:Int):Void;

	/** Box2D v3. Enable or disable contact events on all body shapes. **/
	@:native('enable_contact_events')
	static function enableContactEvents(body:B2Body, enable:Bool):Void;

	/** Box2D v3. Enable or disable hit events on all body shapes. **/
	@:native('enable_hit_events')
	static function enableHitEvents(body:B2Body, enable:Bool):Void;

	/** Box2D v3. You can disable sleeping on this body. If you disable sleeping, the body will be woken. **/
	@:native('enable_sleep')
	static function enableSleep(body:B2Body, enable:Bool):Void;

	/** Box2D v3. Returns the current touching contacts. **/
	@:native('get_contact_data')
	static function getContactData(body:B2Body):LuaArray<B2Contact>;

	/** Box2D v2. Get the fixtures attached to this body. **/
	@:native('get_fixtures')
	static function getFixtures(body:B2Body):LuaArray<B2FixtureInfo>;

	/** Returns the tracked joints attached to the body. **/
	@:native('get_joints')
	static function getJoints(body:B2Body):LuaArray<B2Joint>;

	/** Box2D v3. Get the local position of the center of mass. **/
	@:native('get_local_center_of_mass')
	static function getLocalCenterOfMass(body:B2Body):Vector3;

	/** Returns mass, center of mass and inertia. **/
	@:native('get_mass_data')
	static function getMassData(body:B2Body):B2MassData;

	/** Box2D v3. Returns the body name, or null if unnamed. **/
	@:native('get_name')
	static function getName(body:B2Body):Null<String>;

	/** Box2D v3. Get the rotational inertia of the body about the local origin. **/
	@:native('get_rotational_inertia')
	static function getRotationalInertia(body:B2Body):Float;

	/** Box2D v3. Get the list of all shapes attached to this body. **/
	@:native('get_shapes')
	static function getShapes(body:B2Body):LuaArray<B2ShapeInfo>;

	/** Box2D v3. Get the sleep velocity threshold. **/
	@:native('get_sleep_threshold')
	static function getSleepThreshold(body:B2Body):Float;

	/** Returns position and angle in radians. **/
	@:native('get_transform')
	static function getTransform(body:B2Body):B2Transform;

	/** Box2D v3. Get the world position of the center of mass. **/
	@:native('get_world_center_of_mass')
	static function getWorldCenterOfMass(body:B2Body):Vector3;

	/** Box2D v3. Is this body allowed to sleep. **/
	@:native('is_sleeping_enabled')
	static function isSleepingEnabled(body:B2Body):Bool;

	/** Box2D v3. Validate a body handle. **/
	@:native('is_valid')
	static function isValid(body:B2Body):Bool;

	/** Recalculates the mass properties from the attached shapes. **/
	@:native('reset_mass_data')
	static function resetMassData(body:B2Body):Void;

	/** Overrides the mass properties calculated from attached shapes. **/
	@:native('set_mass_data')
	static function setMassData(body:B2Body, data:B2MassData):Void;

	/** Box2D v3. Set the body name. Names are truncated to 10 characters. **/
	@:native('set_name')
	static function setName(body:B2Body, name:String):Void;

	/** Box2D v3. Set the sleep velocity threshold. **/
	@:native('set_sleep_threshold')
	static function setSleepThreshold(body:B2Body, threshold:Float):Void;

	/** Box2D v3. Set velocity to reach a target transform. **/
	@:native('set_target_transform')
	static function setTargetTransform(body:B2Body, position:Vector3, angle:Float, timeStep:Float):Void;

	/** Box2D v2. Prints the body representation to the log. **/
	static function dump(body:B2Body):Void;

	/** Box2D v2. Returns the next body in the world, or null at the end of the list. **/
	@:native('get_next')
	static function getNext(body:B2Body):Null<B2Body>;

	/** Returns the force acting on the body. **/
	@:native('get_force')
	static function getForce(body:B2Body):Vector3;

	/** Returns the velocity at a point in world coordinates. **/
	@:native('get_linear_velocity_from_world_point')
	static function getLinearVelocityFromWorldPoint(body:B2Body, point:Vector3):Vector3;

	/** Returns the velocity at a point in local coordinates. **/
	@:native('get_linear_velocity_from_local_point')
	static function getLinearVelocityFromLocalPoint(body:B2Body, point:Vector3):Vector3;

	/** Returns whether the body can sleep. **/
	@:native('is_sleeping_allowed')
	static function isSleepingAllowed(body:B2Body):Bool;

	/** Disabling sleep also wakes the body. **/
	@:native('set_sleeping_allowed')
	static function setSleepingAllowed(body:B2Body, enable:Bool):Void;

	@:native('is_awake')
	static function isAwake(body:B2Body):Bool;

	@:native('is_bullet')
	static function isBullet(body:B2Body):Bool;

	@:native('is_fixed_rotation')
	static function isFixedRotation(body:B2Body):Bool;

	@:native('is_active')
	static function isActive(body:B2Body):Bool;

	@:native('set_active')
	static function setActive(body:B2Body, active:Bool):Void;

	/**
	 * Apply an angular impulse.
	 *
	 * @param body body
	 * @param impulse the angular impulse in units of `kgmm/s`
	**/
	@:native('apply_angular_impulse')
	static function applyAngularImpulse(body:B2Body, impulse:Float):Void;

	/**
	 * Apply a force at a world point. If the force is not applied at the center of mass, it will generate a torque and affect the angular velocity. This wakes up the body.
	 *
	 * @param body body
	 * @param force the world force vector, usually in Newtons (N).
	 * @param point the world position of the point of application.
	**/
	@:native('apply_force')
	static function applyForce(body:B2Body, force:Vector3, point:Vector3):Void;

	/**
	 * Apply a force to the center of mass. This wakes up the body.
	 *
	 * @param body body
	 * @param force the world force vector, usually in Newtons (N).
	**/
	@:native('apply_force_to_center')
	static function applyForceToCenter(body:B2Body, force:Vector3):Void;

	/**
	 * Apply an impulse at a point. This immediately modifies the velocity. It also modifies the angular velocity if the point of application is not at the center of mass. This wakes up the body.
	 *
	 * @param body body
	 * @param impulse the world impulse vector, usually in N-seconds or kg-m/s.
	 * @param point the world position of the point of application.
	**/
	@:native('apply_linear_impulse')
	static function applyLinearImpulse(body:B2Body, impulse:Vector3, point:Vector3):Void;

	/**
	 * Apply a torque. This affects the angular velocity without affecting the linear velocity of the center of mass. This wakes up the body.
	 *
	 * @param body body
	 * @param torque about the z-axis (out of the screen), usually in N-m.
	**/
	@:native('apply_torque')
	static function applyTorque(body:B2Body, torque:Float):Void;

	/**
	 * Get the angular damping of the body.
	 *
	 * @param body body
	 * @return the angular damping of the body.
	**/
	@:native('get_angular_damping')
	static function getAngularDamping(body:B2Body):Float;

	/**
	 * Get the angular velocity.
	 *
	 * @param body body
	 * @return the angular velocity in radians/second.
	**/
	@:native('get_angular_velocity')
	static function getAngularVelocity(body:B2Body):Float;

	/**
	 * Get the gravity scale of the body.
	 *
	 * @param body body
	 * @return the gravity scale of the body.
	**/
	@:native('get_gravity_scale')
	static function getGravityScale(body:B2Body):Float;

	/**
	 * Get the rotational inertia of the body about the local origin.
	 *
	 * @param body body
	 * @return the rotational inertia, usually in kg-m^2.
	**/
	@:native('get_inertia')
	static function getInertia(body:B2Body):Float;

	/**
	 * Get the linear damping of the body.
	 *
	 * @param body body
	 * @return the linear damping of the body.
	**/
	@:native('get_linear_damping')
	static function getLinearDamping(body:B2Body):Float;

	/**
	 * Get the linear velocity of the center of mass.
	 *
	 * @param body body
	 * @return the linear velocity of the center of mass.
	**/
	@:native('get_linear_velocity')
	static function getLinearVelocity(body:B2Body):Vector3;

	/**
	 * Get the local position of the center of mass.
	 *
	 * @param body body
	 * @return the local position of the center of mass.
	**/
	@:native('get_local_center')
	static function getLocalCenter(body:B2Body):Vector3;

	/**
	 * Gets a local point relative to the body's origin given a world point.
	 *
	 * @param body body
	 * @param world_point a point in world coordinates.
	 * @return the corresponding local point relative to the body's origin.
	**/
	@:native('get_local_point')
	static function getLocalPoint(body:B2Body, world_point:Vector3):Vector3;

	/**
	 * Gets a local vector given a world vector.
	 *
	 * @param body body
	 * @param world_vector a vector in world coordinates.
	 * @return the corresponding local vector.
	**/
	@:native('get_local_vector')
	static function getLocalVector(body:B2Body, world_vector:Vector3):Vector3;

	/**
	 * Get the total mass of the body.
	 *
	 * @param body body
	 * @return the mass, usually in kilograms (kg).
	**/
	@:native('get_mass')
	static function getMass(body:B2Body):Float;

	/**
	 * Get the world body origin position.
	 *
	 * @param body body
	 * @return the world position of the body's origin.
	**/
	@:native('get_position')
	static function getPosition(body:B2Body):Vector3;

	/**
	 * Get the body rotation.
	 *
	 * @param body body
	 * @return the current world rotation angle in radians.
	**/
	@:native('get_angle')
	static function getRotation(body:B2Body):Float;

	/** Returns the current world rotation in radians. **/
	@:native('get_angle')
	static function getAngle(body:B2Body):Float;

	/**
	 * Get the body type. A dynamic body is fully simulated. Static bodies do not move. Kinematic bodies are not subject to forces but can move with a linear velocity.
	 *
	 * @param body body
	 * @return the body type: Static, Kinematic, or Dynamic
	**/
	@:native('get_type')
	static function getType(body:B2Body):B2BodyType;

	/**
	 * Gets the Box2D world to which this body belongs.
	 *
	 * @param body body
	 * @return the world this body belongs to
	**/
	@:native('get_world')
	static function getWorld(body:B2Body):B2World;

	/**
	 * Get the world position of the center of mass.
	 *
	 * @param body body
	 * @return the world position of the center of mass.
	**/
	@:native('get_world_center')
	static function getWorldCenter(body:B2Body):Vector3;

	/**
	 * Get the world coordinates of a point given the local coordinates.
	 *
	 * @param body body
	 * @param local_point a point on the body measured relative the body's origin.
	 * @return the same point expressed in world coordinates.
	**/
	@:native('get_world_point')
	static function getWorldPoint(body:B2Body, local_point:Vector3):Vector3;

	/**
	 * Get the world coordinates of a vector given the local coordinates.
	 *
	 * @param body body
	 * @param local_vector a vector fixed in the body.
	 * @return the same vector expressed in world coordinates.
	**/
	@:native('get_world_vector')
	static function getWorldVector(body:B2Body, local_vector:Vector3):Vector3;

	/**
	 * Set the angular damping of the body.
	 *
	 * @param body body
	 * @param damping the new angular damping.
	**/
	@:native('set_angular_damping')
	static function setAngularDamping(body:B2Body, damping:Float):Void;

	/**
	 * Set the angular velocity.
	 *
	 * @param body body
	 * @param velocity the new angular velocity in radians/second.
	**/
	@:native('set_angular_velocity')
	static function setAngularVelocity(body:B2Body, velocity:Float):Void;

	/**
	 * Set the sleep state of the body. A sleeping body has very low CPU cost.
	 *
	 * @param body body
	 * @param awake set to true to wake the body, false to put it to sleep.
	**/
	@:native('set_awake')
	static function setAwake(body:B2Body, awake:Bool):Void;

	/**
	 * Set the bullet state of the body. Bullet bodies are subject to continuous collision detection with dynamic bodies.
	 *
	 * @param body body
	 * @param bullet set to true to enable continuous collision detection with dynamic bodies.
	**/
	@:native('set_bullet')
	static function setBullet(body:B2Body, bullet:Bool):Void;

	/**
	 * Set the fixed rotation state of the body. Fixed rotation bodies do not rotate.
	 *
	 * @param body body
	 * @param fixed_rotation set to true to prevent body from rotating.
	**/
	@:native('set_fixed_rotation')
	static function setFixedRotation(body:B2Body, fixed_rotation:Bool):Void;

	/**
	 * Set the gravity scale of the body.
	 *
	 * @param body body
	 * @param scale the new gravity scale.
	**/
	@:native('set_gravity_scale')
	static function setGravityScale(body:B2Body, scale:Float):Void;

	/**
	 * Set the linear damping of the body.
	 *
	 * @param body body
	 * @param damping the new linear damping.
	**/
	@:native('set_linear_damping')
	static function setLinearDamping(body:B2Body, damping:Float):Void;

	/**
	 * Set the linear velocity of the center of mass.
	 *
	 * @param body body
	 * @param velocity the new linear velocity of the center of mass.
	**/
	@:native('set_linear_velocity')
	static function setLinearVelocity(body:B2Body, velocity:Vector3):Void;

	/**
	 * Set the position of the body's origin.
	 *
	 * @param body body
	 * @param position the world position of the body's origin.
	**/
	static inline function setPosition(body:B2Body, position:Vector3):Void {
		setTransform(body, position, getRotation(body));
	}

	/**
	 * Set the body rotation.
	 *
	 * @param body body
	 * @param angle the new rotation angle in radians.
	**/
	static inline function setRotation(body:B2Body, angle:Float):Void {
		setTransform(body, getPosition(body), angle);
	}

	/**
	 * Set the position and angle of the body.
	 *
	 * @param body body
	 * @param position the world position of the body's origin.
	 * @param angle the world rotation angle in radians.
	**/
	@:native('set_transform')
	static function setTransform(body:B2Body, position:Vector3, angle:Float):Void;

	/**
	 * Set the body type. A dynamic body is fully simulated. Static bodies do not move. Kinematic bodies are not subject to forces but can move with a linear velocity.
	 *
	 * @param body body
	 * @param type the body type: Static, Kinematic, or Dynamic
	**/
	@:native('set_type')
	static function setType(body:B2Body, type:B2BodyType):Void;
}

@:native("_G.b2d.fixture")
extern final class B2Fixture {
	/** Box2D v2. Returns the bounds in world coordinates. **/
	@:native('get_aabb')
	static function getAabb(body:B2Body, fixtureIndex:Int, ?childIndex:Int):B2Aabb;

	/** Box2D v2. Get fixture density. **/
	@:native('get_density')
	static function getDensity(body:B2Body, fixtureIndex:Int):Float;

	/** Box2D v2. Returns the collision filter. **/
	@:native('get_filter_data')
	static function getFilterData(body:B2Body, fixtureIndex:Int, ?childIndex:Int):B2Filter;

	/** Box2D v2. Get fixture friction. **/
	@:native('get_friction')
	static function getFriction(body:B2Body, fixtureIndex:Int):Float;

	/** Box2D v2. Get fixture restitution. **/
	@:native('get_restitution')
	static function getRestitution(body:B2Body, fixtureIndex:Int):Float;

	/** Box2D v2. Returns the geometry. **/
	@:native('get_shape')
	static function getShape(body:B2Body, fixtureIndex:Int):B2Geometry;

	/** Box2D v2. Returns the fixture type. **/
	@:native('get_type')
	static function getType(body:B2Body, fixtureIndex:Int):B2ShapeType;

	/** Box2D v2. Check if a fixture is a sensor. **/
	@:native('is_sensor')
	static function isSensor(body:B2Body, fixtureIndex:Int):Bool;

	/** Box2D v2. Refilter a fixture. **/
	static function refilter(body:B2Body, fixtureIndex:Int, ?touchProxies:Bool):Void;

	/** Box2D v2. Set fixture density. **/
	@:native('set_density')
	static function setDensity(body:B2Body, fixtureIndex:Int, density:Float, ?updateMass:Bool):Void;

	/** Box2D v2. Set fixture filter data for a child shape. **/
	@:native('set_filter_data')
	static function setFilterData(body:B2Body, fixtureIndex:Int, childIndex:Int, filter:B2Filter):Void;

	/** Box2D v2. Set fixture friction. **/
	@:native('set_friction')
	static function setFriction(body:B2Body, fixtureIndex:Int, friction:Float):Void;

	/** Box2D v2. Set fixture restitution. **/
	@:native('set_restitution')
	static function setRestitution(body:B2Body, fixtureIndex:Int, restitution:Float):Void;

	/** Box2D v2. Set sensor mode for a fixture. **/
	@:native('set_sensor')
	static function setSensor(body:B2Body, fixtureIndex:Int, enabled:Bool):Void;

	/** Box2D v2. Set the fixture shape geometry. **/
	@:native('set_shape')
	static function setShape(body:B2Body, fixtureIndex:Int, geometry:B2Geometry, ?updateMass:Bool):Void;

	/** Box2D v2. Test a point against a fixture. **/
	@:native('test_point')
	static function testPoint(body:B2Body, fixtureIndex:Int, point:Vector3):Bool;
}

@:native("_G.b2d.joint")
extern final class B2Joint {
	/** Create a distance joint. **/
	@:native('create_distance')
	static function createDistance(bodyA:B2Body, bodyB:B2Body, ?definition:B2DistanceJointDefinition):B2Joint;

	/** Box2D v3. Create a filter joint. **/
	@:native('create_filter')
	static function createFilter(bodyA:B2Body, bodyB:B2Body, ?definition:B2FilterJointDefinition):B2Joint;

	/** Box2D v2. Create a friction joint. **/
	@:native('create_friction')
	static function createFriction(bodyA:B2Body, bodyB:B2Body, ?definition:B2FrictionJointDefinition):B2Joint;

	/** Box2D v2. Create a gear joint. **/
	@:native('create_gear')
	static function createGear(joint1:B2Joint, joint2:B2Joint, ?definition:B2GearJointDefinition):B2Joint;

	/** Box2D v3. Create a motor joint. **/
	@:native('create_motor')
	static function createMotor(bodyA:B2Body, bodyB:B2Body, ?definition:B2MotorJointDefinition):B2Joint;

	/** Box2D v2. Create a mouse joint. **/
	@:native('create_mouse')
	static function createMouse(bodyA:B2Body, bodyB:B2Body, ?definition:B2MouseJointDefinition):B2Joint;

	/** Create a prismatic joint. **/
	@:native('create_prismatic')
	static function createPrismatic(bodyA:B2Body, bodyB:B2Body, ?definition:B2PrismaticJointDefinition):B2Joint;

	/** Box2D v2. Create a pulley joint. **/
	@:native('create_pulley')
	static function createPulley(bodyA:B2Body, bodyB:B2Body, ?definition:B2PulleyJointDefinition):B2Joint;

	/** Create a revolute joint. **/
	@:native('create_revolute')
	static function createRevolute(bodyA:B2Body, bodyB:B2Body, ?definition:B2RevoluteJointDefinition):B2Joint;

	/** Box2D v2. Create a rope joint. **/
	@:native('create_rope')
	static function createRope(bodyA:B2Body, bodyB:B2Body, ?definition:B2RopeJointDefinition):B2Joint;

	/** Create a weld joint. **/
	@:native('create_weld')
	static function createWeld(bodyA:B2Body, bodyB:B2Body, ?definition:B2WeldJointDefinition):B2Joint;

	/** Create a wheel joint. **/
	@:native('create_wheel')
	static function createWheel(bodyA:B2Body, bodyB:B2Body, ?definition:B2WheelJointDefinition):B2Joint;

	/** Destroy a joint created by b2d.joint. **/
	static function destroy(joint:B2Joint):Void;

	/** Enable or disable joint limits. **/
	@:native('enable_limit')
	static function enableLimit(joint:B2Joint, enable:Bool):Void;

	/** Enable or disable the joint motor. **/
	@:native('enable_motor')
	static function enableMotor(joint:B2Joint, enable:Bool):Void;

	/** Box2D v3. Enable or disable joint spring behavior. **/
	@:native('enable_spring')
	static function enableSpring(joint:B2Joint, enable:Bool):Void;

	/** Get the world anchor on body A. **/
	@:native('get_anchor_a')
	static function getAnchorA(joint:B2Joint):Vector3;

	/** Get the world anchor on body B. **/
	@:native('get_anchor_b')
	static function getAnchorB(joint:B2Joint):Vector3;

	/** Box2D v3. Get weld joint angular damping ratio. **/
	@:native('get_angular_damping_ratio')
	static function getAngularDampingRatio(joint:B2Joint):Float;

	/** Box2D v3. Get weld joint angular frequency. **/
	@:native('get_angular_hertz')
	static function getAngularHertz(joint:B2Joint):Float;

	/** Box2D v3. Get the motor joint angular velocity in radians per second. **/
	@:native('get_angular_velocity')
	static function getAngularVelocity(joint:B2Joint):Float;

	/** Get the first body connected to a joint. **/
	@:native('get_body_a')
	static function getBodyA(joint:B2Joint):B2Body;

	/** Get the second body connected to a joint. **/
	@:native('get_body_b')
	static function getBodyB(joint:B2Joint):B2Body;

	/** Get whether connected bodies can collide. **/
	@:native('get_collide_connected')
	static function getCollideConnected(joint:B2Joint):Bool;

	/** Box2D v3. Get the joint constraint frequency in hertz and damping ratio. **/
	@:native('get_constraint_tuning')
	static function getConstraintTuning(joint:B2Joint):B2ConstraintTuning;

	/** Box2D v3. Get the current distance joint length. **/
	@:native('get_current_length')
	static function getCurrentLength(joint:B2Joint):Float;

	/** Alias for b2d.joint.get_spring_damping_ratio. **/
	@:native('get_damping_ratio')
	static function getDampingRatio(joint:B2Joint):Float;

	/** Alias for b2d.joint.get_spring_hertz. **/
	@:native('get_frequency')
	static function getFrequency(joint:B2Joint):Float;

	/** Box2D v2. Get pulley ground anchor A. **/
	@:native('get_ground_anchor_a')
	static function getGroundAnchorA(joint:B2Joint):Vector3;

	/** Box2D v2. Get pulley ground anchor B. **/
	@:native('get_ground_anchor_b')
	static function getGroundAnchorB(joint:B2Joint):Vector3;

	/** Alias for b2d.joint.get_spring_hertz. **/
	@:native('get_hertz')
	static function getHertz(joint:B2Joint):Float;

	/** Box2D v2. Get the first joint connected to a gear joint. **/
	@:native('get_joint1')
	static function getJoint1(joint:B2Joint):B2Joint;

	/** Box2D v2. Get the second joint connected to a gear joint. **/
	@:native('get_joint2')
	static function getJoint2(joint:B2Joint):B2Joint;

	/** Get revolute joint angle. **/
	@:native('get_joint_angle')
	static function getJointAngle(joint:B2Joint):Float;

	/** Get joint speed. **/
	@:native('get_joint_speed')
	static function getJointSpeed(joint:B2Joint):Float;

	/** Get joint translation. **/
	@:native('get_joint_translation')
	static function getJointTranslation(joint:B2Joint):Float;

	/** Get the distance joint length. **/
	@:native('get_length')
	static function getLength(joint:B2Joint):Float;

	/** Box2D v2. Get pulley segment length A. **/
	@:native('get_length_a')
	static function getLengthA(joint:B2Joint):Float;

	/** Box2D v2. Get pulley segment length B. **/
	@:native('get_length_b')
	static function getLengthB(joint:B2Joint):Float;

	/** Box2D v2. Get rope limit state. **/
	@:native('get_limit_state')
	static function getLimitState(joint:B2Joint):B2LimitState;

	/** Box2D v3. Get weld joint linear damping ratio. **/
	@:native('get_linear_damping_ratio')
	static function getLinearDampingRatio(joint:B2Joint):Float;

	/** Box2D v3. Get weld joint linear frequency. **/
	@:native('get_linear_hertz')
	static function getLinearHertz(joint:B2Joint):Float;

	/** Box2D v3. Get the motor joint linear velocity. **/
	@:native('get_linear_velocity')
	static function getLinearVelocity(joint:B2Joint):Vector3;

	/** Box2D v2. Get the local anchor on body A. **/
	@:native('get_local_anchor_a')
	static function getLocalAnchorA(joint:B2Joint):Vector3;

	/** Box2D v2. Get the local anchor on body B. **/
	@:native('get_local_anchor_b')
	static function getLocalAnchorB(joint:B2Joint):Vector3;

	/** Box2D v2. Get the local axis on body A. **/
	@:native('get_local_axis_a')
	static function getLocalAxisA(joint:B2Joint):Vector3;

	/** Box2D v3. Get the local joint frame on body A. **/
	@:native('get_local_frame_a')
	static function getLocalFrameA(joint:B2Joint):B2Transform;

	/** Box2D v3. Get the local joint frame on body B. **/
	@:native('get_local_frame_b')
	static function getLocalFrameB(joint:B2Joint):B2Transform;

	/** Get the lower joint limit. **/
	@:native('get_lower_limit')
	static function getLowerLimit(joint:B2Joint):Float;

	/** Box2D v2. Get maximum force. **/
	@:native('get_max_force')
	static function getMaxForce(joint:B2Joint):Float;

	/** Get the distance joint maximum length. **/
	@:native('get_max_length')
	static function getMaxLength(joint:B2Joint):Float;

	/** Get maximum motor force. **/
	@:native('get_max_motor_force')
	static function getMaxMotorForce(joint:B2Joint):Float;

	/** Get maximum motor torque. **/
	@:native('get_max_motor_torque')
	static function getMaxMotorTorque(joint:B2Joint):Float;

	/** Box2D v3. Get the motor joint max spring force. **/
	@:native('get_max_spring_force')
	static function getMaxSpringForce(joint:B2Joint):Float;

	/** Box2D v3. Get the motor joint max spring torque. **/
	@:native('get_max_spring_torque')
	static function getMaxSpringTorque(joint:B2Joint):Float;

	/** Box2D v2. Get maximum torque. **/
	@:native('get_max_torque')
	static function getMaxTorque(joint:B2Joint):Float;

	/** Box2D v3. Get the motor joint max velocity force. **/
	@:native('get_max_velocity_force')
	static function getMaxVelocityForce(joint:B2Joint):Float;

	/** Box2D v3. Get the motor joint max velocity torque. **/
	@:native('get_max_velocity_torque')
	static function getMaxVelocityTorque(joint:B2Joint):Float;

	/** Box2D v3. Get the distance joint minimum length. **/
	@:native('get_min_length')
	static function getMinLength(joint:B2Joint):Float;

	/** Get current motor force. **/
	@:native('get_motor_force')
	static function getMotorForce(joint:B2Joint):Float;

	/** Get motor speed. **/
	@:native('get_motor_speed')
	static function getMotorSpeed(joint:B2Joint):Float;

	/** Get current motor torque. **/
	@:native('get_motor_torque')
	static function getMotorTorque(joint:B2Joint):Float;

	/** Box2D v2. Get the target for a mouse joint. **/
	@:native('get_mouse_target')
	static function getMouseTarget(joint:B2Joint):Vector3;

	/** Box2D v2. Get joint ratio. **/
	@:native('get_ratio')
	static function getRatio(joint:B2Joint):Float;

	/** Get reaction force. **/
	@:native('get_reaction_force')
	static function getReactionForce(joint:B2Joint):Vector3;

	/** Get reaction torque. **/
	@:native('get_reaction_torque')
	static function getReactionTorque(joint:B2Joint):Float;

	/** Box2D v2. Get the reference angle of a prismatic, revolute or weld joint. **/
	@:native('get_reference_angle')
	static function getReferenceAngle(joint:B2Joint):Float;

	/** Get spring damping ratio. **/
	@:native('get_spring_damping_ratio')
	static function getSpringDampingRatio(joint:B2Joint):Float;

	/** Box2D v3. Get spring frequency. **/
	@:native('get_spring_hertz')
	static function getSpringHertz(joint:B2Joint):Float;

	/** Returns the joint type. **/
	@:native('get_type')
	static function getType(joint:B2Joint):B2JointType;

	/** Get the upper joint limit. **/
	@:native('get_upper_limit')
	static function getUpperLimit(joint:B2Joint):Float;

	/** Box2D v3. Returns the owning world. **/
	@:native('get_world')
	static function getWorld(joint:B2Joint):B2World;

	/** Box2D v2. Get whether the joint is active. **/
	@:native('is_active')
	static function isActive(joint:B2Joint):Bool;

	/** Get whether joint limits are enabled. **/
	@:native('is_limit_enabled')
	static function isLimitEnabled(joint:B2Joint):Bool;

	/** Get whether the joint motor is enabled. **/
	@:native('is_motor_enabled')
	static function isMotorEnabled(joint:B2Joint):Bool;

	/** Box2D v3. Get whether joint spring behavior is enabled. **/
	@:native('is_spring_enabled')
	static function isSpringEnabled(joint:B2Joint):Bool;

	/** Box2D v3. Validate a joint handle. **/
	@:native('is_valid')
	static function isValid(joint:B2Joint):Bool;

	/** Box2D v3. Set weld joint angular damping ratio. **/
	@:native('set_angular_damping_ratio')
	static function setAngularDampingRatio(joint:B2Joint, ratio:Float):Void;

	/** Box2D v3. Set weld joint angular frequency. **/
	@:native('set_angular_hertz')
	static function setAngularHertz(joint:B2Joint, hertz:Float):Void;

	/** Box2D v3. Set the motor joint angular velocity in radians per second. **/
	@:native('set_angular_velocity')
	static function setAngularVelocity(joint:B2Joint, velocity:Float):Void;

	/** Box2D v3. Set whether connected bodies can collide. **/
	@:native('set_collide_connected')
	static function setCollideConnected(joint:B2Joint, collide:Bool):Void;

	/** Box2D v3. Set the joint constraint frequency in hertz and damping ratio. **/
	@:native('set_constraint_tuning')
	static function setConstraintTuning(joint:B2Joint, hertz:Float, dampingRatio:Float):Void;

	/** Alias for b2d.joint.set_spring_damping_ratio. **/
	@:native('set_damping_ratio')
	static function setDampingRatio(joint:B2Joint, ratio:Float):Void;

	/** Alias for b2d.joint.set_spring_hertz. **/
	@:native('set_frequency')
	static function setFrequency(joint:B2Joint, frequency:Float):Void;

	/** Alias for b2d.joint.set_spring_hertz. **/
	@:native('set_hertz')
	static function setHertz(joint:B2Joint, hertz:Float):Void;

	/** Set the distance joint length. **/
	@:native('set_length')
	static function setLength(joint:B2Joint, length:Float):Void;

	/** Box2D v3. Set the distance joint length range. **/
	@:native('set_length_range')
	static function setLengthRange(joint:B2Joint, minLength:Float, maxLength:Float):Void;

	/** Set joint limits. **/
	@:native('set_limits')
	static function setLimits(joint:B2Joint, lower:Float, upper:Float):Void;

	/** Box2D v3. Set weld joint linear damping ratio. **/
	@:native('set_linear_damping_ratio')
	static function setLinearDampingRatio(joint:B2Joint, ratio:Float):Void;

	/** Box2D v3. Set weld joint linear frequency. **/
	@:native('set_linear_hertz')
	static function setLinearHertz(joint:B2Joint, hertz:Float):Void;

	/** Box2D v3. Set the motor joint linear velocity. **/
	@:native('set_linear_velocity')
	static function setLinearVelocity(joint:B2Joint, velocity:Vector3):Void;

	/** Box2D v3. Set the local joint frame on body A. **/
	@:native('set_local_frame_a')
	static function setLocalFrameA(joint:B2Joint, frame:B2LocalFrame):Void;

	/** Box2D v3. Set the local joint frame on body B. **/
	@:native('set_local_frame_b')
	static function setLocalFrameB(joint:B2Joint, frame:B2LocalFrame):Void;

	/** Box2D v2. Set maximum force. **/
	@:native('set_max_force')
	static function setMaxForce(joint:B2Joint, force:Float):Void;

	/** Set the distance joint maximum length. **/
	@:native('set_max_length')
	static function setMaxLength(joint:B2Joint, length:Float):Void;

	/** Set maximum motor force. **/
	@:native('set_max_motor_force')
	static function setMaxMotorForce(joint:B2Joint, force:Float):Void;

	/** Set maximum motor torque. **/
	@:native('set_max_motor_torque')
	static function setMaxMotorTorque(joint:B2Joint, torque:Float):Void;

	/** Box2D v3. Set the motor joint max spring force. **/
	@:native('set_max_spring_force')
	static function setMaxSpringForce(joint:B2Joint, force:Float):Void;

	/** Box2D v3. Set the motor joint max spring torque. **/
	@:native('set_max_spring_torque')
	static function setMaxSpringTorque(joint:B2Joint, torque:Float):Void;

	/** Box2D v2. Set maximum torque. **/
	@:native('set_max_torque')
	static function setMaxTorque(joint:B2Joint, torque:Float):Void;

	/** Box2D v3. Set the motor joint max velocity force. **/
	@:native('set_max_velocity_force')
	static function setMaxVelocityForce(joint:B2Joint, force:Float):Void;

	/** Box2D v3. Set the motor joint max velocity torque. **/
	@:native('set_max_velocity_torque')
	static function setMaxVelocityTorque(joint:B2Joint, torque:Float):Void;

	/** Box2D v3. Set the distance joint minimum length. **/
	@:native('set_min_length')
	static function setMinLength(joint:B2Joint, length:Float):Void;

	/** Set motor speed. **/
	@:native('set_motor_speed')
	static function setMotorSpeed(joint:B2Joint, speed:Float):Void;

	/** Box2D v2. Set the target for a mouse joint. **/
	@:native('set_mouse_target')
	static function setMouseTarget(joint:B2Joint, target:Vector3):Void;

	/** Box2D v2. Set gear joint ratio. **/
	@:native('set_ratio')
	static function setRatio(joint:B2Joint, ratio:Float):Void;

	/** Set spring damping ratio. **/
	@:native('set_spring_damping_ratio')
	static function setSpringDampingRatio(joint:B2Joint, ratio:Float):Void;

	/** Box2D v3. Set spring frequency. **/
	@:native('set_spring_hertz')
	static function setSpringHertz(joint:B2Joint, hertz:Float):Void;

	/** Box2D v3. Wake the bodies connected to a joint. **/
	@:native('wake_bodies')
	static function wakeBodies(joint:B2Joint):Void;
}

@:native("_G.b2d.shape")
extern final class B2Shape {
	/** Box2D v3. Check if contact events are enabled for a shape. **/
	@:native('are_contact_events_enabled')
	static function areContactEventsEnabled(shape:B2Shape):Bool;

	/** Box2D v3. Check if hit events are enabled for a shape. **/
	@:native('are_hit_events_enabled')
	static function areHitEventsEnabled(shape:B2Shape):Bool;

	/** Box2D v3. Check if pre-solve events are enabled for a shape. **/
	@:native('are_pre_solve_events_enabled')
	static function arePreSolveEventsEnabled(shape:B2Shape):Bool;

	/** Box2D v3. Check if sensor events are enabled for a shape. **/
	@:native('are_sensor_events_enabled')
	static function areSensorEventsEnabled(shape:B2Shape):Bool;

	/** Box2D v3. Enable or disable contact events for a shape. **/
	@:native('enable_contact_events')
	static function enableContactEvents(shape:B2Shape, enable:Bool):Void;

	/** Box2D v3. Enable or disable hit events for a shape. **/
	@:native('enable_hit_events')
	static function enableHitEvents(shape:B2Shape, enable:Bool):Void;

	/** Box2D v3. Enable or disable pre-solve events for a shape. **/
	@:native('enable_pre_solve_events')
	static function enablePreSolveEvents(shape:B2Shape, enable:Bool):Void;

	/** Box2D v3. Enable or disable sensor events for a shape. **/
	@:native('enable_sensor_events')
	static function enableSensorEvents(shape:B2Shape, enable:Bool):Void;

	/** Box2D v3. Returns the bounds in world coordinates. **/
	@:native('get_aabb')
	static function getAabb(shape:B2Shape):B2Aabb;

	/** Box2D v3. Get the body owning a shape. **/
	@:native('get_body')
	static function getBody(shape:B2Shape):B2Body;

	/** Box2D v3. Get the closest point on a shape. **/
	@:native('get_closest_point')
	static function getClosestPoint(shape:B2Shape, target:Vector3):Vector3;

	/** Box2D v3. Get shape contact capacity. **/
	@:native('get_contact_capacity')
	static function getContactCapacity(shape:B2Shape):Int;

	/** Box2D v3. Returns the current touching contacts. **/
	@:native('get_contact_data')
	static function getContactData(shape:B2Shape):LuaArray<B2Contact>;

	/** Box2D v3. Get shape density. **/
	@:native('get_density')
	static function getDensity(shape:B2Shape):Float;

	/** Box2D v3. Returns the collision filter. **/
	@:native('get_filter_data')
	static function getFilterData(shape:B2Shape):B2Filter;

	/** Box2D v3. Get shape friction. **/
	@:native('get_friction')
	static function getFriction(shape:B2Shape):Float;

	/** Box2D v3. Returns mass, center of mass and inertia. **/
	@:native('get_mass_data')
	static function getMassData(shape:B2Shape):B2MassData;

	/** Box2D v3. Get shape material id. **/
	@:native('get_material')
	static function getMaterial(shape:B2Shape):Int;

	/** Box2D v3. Get shape restitution. **/
	@:native('get_restitution')
	static function getRestitution(shape:B2Shape):Float;

	/** Box2D v3. Get sensor overlap capacity. **/
	@:native('get_sensor_capacity')
	static function getSensorCapacity(shape:B2Shape):Int;

	/** Box2D v3. Get sensor overlaps. **/
	@:native('get_sensor_overlaps')
	static function getSensorOverlaps(shape:B2Shape):LuaArray<B2ShapeInfo>;

	/** Box2D v3. Returns the geometry. **/
	@:native('get_shape')
	static function getShape(shape:B2Shape):B2Geometry;

	/** Box2D v3. Returns the shape type. **/
	@:native('get_type')
	static function getType(shape:B2Shape):B2ShapeType;

	/** Box2D v3. Returns the owning world. **/
	@:native('get_world')
	static function getWorld(shape:B2Shape):B2World;

	/** Box2D v3. Check if a shape is a sensor. **/
	@:native('is_sensor')
	static function isSensor(shape:B2Shape):Bool;

	/** Box2D v3. Validate a shape handle. **/
	@:native('is_valid')
	static function isValid(shape:B2Shape):Bool;

	/** Box2D v3. Casts a ray by displacement and returns null on a miss. **/
	@:native('ray_cast')
	static function rayCast(shape:B2Shape, origin:Vector3, translation:Vector3, ?maxFraction:Float):Null<B2ShapeHit>;

	/** Box2D v3. Refilter a shape. **/
	static function refilter(shape:B2Shape):Void;

	/** Box2D v3. Set shape density. **/
	@:native('set_density')
	static function setDensity(shape:B2Shape, density:Float, ?updateMass:Bool):Void;

	/** Box2D v3. Set shape filter data for a child shape. **/
	@:native('set_filter_data')
	static function setFilterData(shape:B2Shape, filter:B2Filter):Void;

	/** Box2D v3. Set shape friction. **/
	@:native('set_friction')
	static function setFriction(shape:B2Shape, friction:Float):Void;

	/** Box2D v3. Set shape material id. **/
	@:native('set_material')
	static function setMaterial(shape:B2Shape, material:Int):Void;

	/** Box2D v3. Set shape restitution. **/
	@:native('set_restitution')
	static function setRestitution(shape:B2Shape, restitution:Float):Void;

	/** Box2D v3. Set sensor mode for a shape. **/
	@:native('set_sensor')
	static function setSensor(shape:B2Shape, enabled:Bool):Void;

	/** Box2D v3. Set a shape's geometry. **/
	@:native('set_shape')
	static function setShape(shape:B2Shape, geometry:B2Geometry, ?updateMass:Bool):Void;

	/** Box2D v3. Test a point against a shape. **/
	@:native('test_point')
	static function testPoint(shape:B2Shape, point:Vector3):Bool;
}

@:native("_G.b2d.chain")
extern final class B2Chain {
	/** Box2D v3. Destroy a chain. **/
	static function destroy(chain:B2Chain):Void;

	/** Box2D v3. Get the parent chain for a chain segment shape. **/
	@:native('from_shape')
	static function fromShape(shape:B2Shape):Null<B2Chain>;

	/** Box2D v3. Get chain friction. **/
	@:native('get_friction')
	static function getFriction(chain:B2Chain):Float;

	/** Box2D v3. Get the chain geometry. **/
	@:native('get_geometry')
	static function getGeometry(chain:B2Chain):B2ChainGeometry;

	/** Box2D v3. Get chain material id. **/
	@:native('get_material')
	static function getMaterial(chain:B2Chain):Int;

	/** Box2D v3. Get chain restitution. **/
	@:native('get_restitution')
	static function getRestitution(chain:B2Chain):Float;

	/** Box2D v3. Get the number of segment shapes in a chain. **/
	@:native('get_segment_count')
	static function getSegmentCount(chain:B2Chain):Int;

	/** Box2D v3. Get the segment shapes owned by a chain. **/
	@:native('get_segments')
	static function getSegments(chain:B2Chain):LuaArray<B2ShapeInfo>;

	/** Box2D v3. Returns the owning world. **/
	@:native('get_world')
	static function getWorld(chain:B2Chain):B2World;

	/** Box2D v3. Validate a chain handle. **/
	@:native('is_valid')
	static function isValid(chain:B2Chain):Bool;

	/** Box2D v3. Set chain friction. **/
	@:native('set_friction')
	static function setFriction(chain:B2Chain, friction:Float):Void;

	/** Box2D v3. Set chain material id. **/
	@:native('set_material')
	static function setMaterial(chain:B2Chain, material:Int):Void;

	/** Box2D v3. Set chain restitution. **/
	@:native('set_restitution')
	static function setRestitution(chain:B2Chain, restitution:Float):Void;
}

@:native("_G.b2d.world")
extern final class B2World {
	/** Box2D v3. Casts by displacement, using an optional filter. Results are unordered. **/
	@:native('cast_mover')
	static function castMover(world:B2World, capsule:B2Capsule, translation:Vector3, ?filter:B2Filter):Float;

	/** Casts by displacement, using an optional filter. Results are unordered. **/
	@:native('cast_ray')
	static function castRay(world:B2World, origin:Vector3, translation:Vector3, ?filter:B2Filter, ?maxResults:Int):B2CastResult;

	/** Returns the closest hit along the displacement, or null. **/
	@:native('cast_ray_closest')
	static function castRayClosest(world:B2World, origin:Vector3, translation:Vector3, ?filter:B2Filter):Null<B2CastHit>;

	/** Casts by displacement, using an optional filter. Results are unordered. **/
	@:native('cast_shape')
	static function castShape(world:B2World, shape:B2Geometry, translation:Vector3, ?filter:B2Filter, ?maxResults:Int):B2CastResult;

	/** Box2D v3. Collide a mover capsule against the world. **/
	@:native('collide_mover')
	static function collideMover(world:B2World, capsule:B2Capsule, ?filter:B2Filter, ?maxResults:Int):LuaArray<B2Plane>;

	/** Box2D v3. Enable or disable continuous collision. **/
	@:native('enable_continuous')
	static function enableContinuous(world:B2World, enable:Bool):Void;

	/** Box2D v3. Enable or disable world sleeping. **/
	@:native('enable_sleeping')
	static function enableSleeping(world:B2World, enable:Bool):Void;

	/** Box2D v3. Enable or disable warm starting. **/
	@:native('enable_warm_starting')
	static function enableWarmStarting(world:B2World, enable:Bool):Void;

	/** Box2D v3. Apply an explosion impulse. **/
	static function explode(world:B2World, definition:B2Explosion):Void;

	/** Box2D v3. Get the number of awake bodies. **/
	@:native('get_awake_body_count')
	static function getAwakeBodyCount(world:B2World):Int;

	/** Box2D v3. Get world counters. **/
	@:native('get_counters')
	static function getCounters(world:B2World):B2Counters;

	/** Box2D v3. Get world gravity. **/
	@:native('get_gravity')
	static function getGravity(world:B2World):Vector3;

	/** Box2D v3. Get the hit event threshold. **/
	@:native('get_hit_event_threshold')
	static function getHitEventThreshold(world:B2World):Float;

	/** Box2D v3. Get the maximum linear speed. **/
	@:native('get_maximum_linear_speed')
	static function getMaximumLinearSpeed(world:B2World):Float;

	/** Box2D v3. Get world profiling data. **/
	@:native('get_profile')
	static function getProfile(world:B2World):B2Profile;

	/** Box2D v3. Get the restitution threshold. **/
	@:native('get_restitution_threshold')
	static function getRestitutionThreshold(world:B2World):Float;

	/** Box2D v3. Get whether continuous collision is enabled. **/
	@:native('is_continuous_enabled')
	static function isContinuousEnabled(world:B2World):Bool;

	/** Box2D v3. Check whether the world is locked. **/
	@:native('is_locked')
	static function isLocked(world:B2World):Bool;

	/** Box2D v3. Get whether world sleeping is enabled. **/
	@:native('is_sleeping_enabled')
	static function isSleepingEnabled(world:B2World):Bool;

	/** Box2D v3. Check whether a world handle is valid. **/
	@:native('is_valid')
	static function isValid(world:B2World):Bool;

	/** Box2D v3. Get whether warm starting is enabled. **/
	@:native('is_warm_starting_enabled')
	static function isWarmStartingEnabled(world:B2World):Bool;

	/** Returns overlapping shapes and query statistics. **/
	@:native('overlap_aabb')
	static function overlapAabb(world:B2World, aabb:B2Aabb, ?filter:B2Filter, ?maxResults:Int):B2OverlapResult;

	/** Returns overlapping shapes and query statistics. **/
	@:native('overlap_shape')
	static function overlapShape(world:B2World, shape:B2Geometry, ?filter:B2Filter, ?maxResults:Int):B2OverlapResult;

	/** Box2D v3. Rebuild the static broad-phase tree. **/
	@:native('rebuild_static_tree')
	static function rebuildStaticTree(world:B2World):Void;

	/** Box2D v3. Set contact solver tuning. **/
	@:native('set_contact_tuning')
	static function setContactTuning(world:B2World, hertz:Float, dampingRatio:Float, pushout:Float):Void;

	/** Box2D v3. Set world gravity. **/
	@:native('set_gravity')
	static function setGravity(world:B2World, gravity:Vector3):Void;

	/** Box2D v3. Set the hit event threshold. **/
	@:native('set_hit_event_threshold')
	static function setHitEventThreshold(world:B2World, threshold:Float):Void;

	/** Box2D v3. Set the maximum linear speed. **/
	@:native('set_maximum_linear_speed')
	static function setMaximumLinearSpeed(world:B2World, speed:Float):Void;

	/** Box2D v3. Set the restitution threshold. **/
	@:native('set_restitution_threshold')
	static function setRestitutionThreshold(world:B2World, threshold:Float):Void;
}

@:native("_G.b2d.joint")
extern enum abstract B2JointType(Int) {
	@:native('JOINT_TYPE_DISTANCE') var Distance;
	@:native('JOINT_TYPE_FILTER') var Filter;
	@:native('JOINT_TYPE_FRICTION') var Friction;
	@:native('JOINT_TYPE_GEAR') var Gear;
	@:native('JOINT_TYPE_MOTOR') var Motor;
	/** Box2D v2 only. **/
	@:native('JOINT_TYPE_MOUSE') var Mouse;
	@:native('JOINT_TYPE_PRISMATIC') var Prismatic;
	@:native('JOINT_TYPE_PULLEY') var Pulley;
	@:native('JOINT_TYPE_REVOLUTE') var Revolute;
	@:native('JOINT_TYPE_ROPE') var Rope;
	@:native('JOINT_TYPE_UNKNOWN') var Unknown;
	@:native('JOINT_TYPE_WELD') var Weld;
	@:native('JOINT_TYPE_WHEEL') var Wheel;
}

@:native("_G.b2d.joint")
extern enum abstract B2LimitState(Int) {
	@:native('LIMIT_STATE_AT_LOWER') var AtLower;
	@:native('LIMIT_STATE_AT_UPPER') var AtUpper;
	@:native('LIMIT_STATE_EQUAL') var Equal;
	@:native('LIMIT_STATE_INACTIVE') var Inactive;
}

@:native("_G.b2d.shape")
extern enum abstract B2ShapeType(Int) {
	@:native('SHAPE_TYPE_BOX') var Box;
	@:native('SHAPE_TYPE_CAPSULE') var Capsule;
	@:native('SHAPE_TYPE_CHAIN') var Chain;
	@:native('SHAPE_TYPE_CIRCLE') var Circle;
	@:native('SHAPE_TYPE_EDGE') var Edge;
	@:native('SHAPE_TYPE_GRID') var Grid;
	@:native('SHAPE_TYPE_POLYGON') var Polygon;
	@:native('SHAPE_TYPE_SEGMENT') var Segment;
}

typedef B2Version = {
	var version:String;
	var major:Int;
	var middle:Int;
	var minor:Int;
}

typedef B2Transform = {
	var position:Vector3;
	var angle:Float;
}

/** Box2D v3 local joint frame. Omitted components retain their current values. **/
typedef B2LocalFrame = {
	var ?position:Vector3;
	/** Rotation in radians. **/
	var ?angle:Float;
}

typedef B2MassData = {
	var mass:Float;
	var center:Vector3;
	var inertia:Float;
}

typedef B2Aabb = {
	var lower:Vector3;
	var upper:Vector3;
}

typedef B2Filter = {
	var ?category_bits:Int;
	var ?mask_bits:Int;
	var ?group_index:Int;
}

typedef B2Capsule = {
	var center1:Vector3;
	var center2:Vector3;
	var radius:Float;
}

/** Geometry fields depend on the shape type. Box dimensions are half extents. **/
typedef B2Geometry = {
	var type:B2ShapeType;
	var ?radius:Float;
	var ?hx:Float;
	var ?hy:Float;
	var ?angle:Float;
	var ?center:Vector3;
	var ?center1:Vector3;
	var ?center2:Vector3;
	var ?v0:Vector3;
	var ?v1:Vector3;
	var ?v2:Vector3;
	var ?v3:Vector3;
	var ?prev_vertex:Vector3;
	var ?next_vertex:Vector3;
	var ?vertices:LuaArray<Vector3>;
	var ?loop:Bool;
}

typedef B2FixtureDefinition = {
	var shape:B2Geometry;
	var ?density:Float;
	var ?friction:Float;
	var ?restitution:Float;
	var ?sensor:Bool;
	var ?is_sensor:Bool;
	var ?filter:B2Filter;
}

typedef B2InlineShapeDefinition = {
	> B2Geometry,
	var ?density:Float;
	var ?friction:Float;
	var ?restitution:Float;
	var ?material:Int;
	var ?sensor:Bool;
	var ?is_sensor:Bool;
	var ?filter:B2Filter;
}

typedef B2ShapeDefinition = {
	> B2FixtureDefinition,
	var ?material:Int;
}

typedef B2FixtureInfo = {
	var index:Int;
	var type:B2ShapeType;
	var sensor:Bool;
	var density:Float;
	var friction:Float;
	var restitution:Float;
	var child_count:Int;
	var ?body:B2Body;
	var ?child_index:Int;
}

typedef B2ShapeInfo = {
	> B2FixtureInfo,
	var shape_id:B2Shape;
	var material:Int;
	var is_chain_segment:Bool;
}

typedef B2ChainDefinition = {
	var vertices:LuaArray<Vector3>;
	var ?loop:Bool;
	var ?prev_vertex:Vector3;
	var ?next_vertex:Vector3;
	var ?friction:Float;
	var ?restitution:Float;
	var ?material:Int;
	var ?filter:B2Filter;
	var ?enable_sensor_events:Bool;
}

typedef B2ChainGeometry = {
	var vertices:LuaArray<Vector3>;
	var loop:Bool;
	var segment_count:Int;
	var ?prev_vertex:Vector3;
	var ?next_vertex:Vector3;
}

typedef B2Contact = {
	var shape_a:B2ShapeInfo;
	var shape_b:B2ShapeInfo;
	var normal:Vector3;
	var rolling_impulse:Float;
	var point_count:Int;
	var points:LuaArray<B2ContactPoint>;
}

typedef B2ContactPoint = {
	var point:Vector3;
	var anchor_a:Vector3;
	var anchor_b:Vector3;
	var separation:Float;
	var normal_impulse:Float;
	var tangent_impulse:Float;
	var total_normal_impulse:Float;
	var normal_velocity:Float;
	var id:Int;
	var persisted:Bool;
}

typedef B2Explosion = {
	var position:Vector3;
	var radius:Float;
	var falloff:Float;
	var impulse_per_length:Float;
	var ?mask_bits:Int;
}

typedef B2Plane = {
	var shape:B2ShapeInfo;
	var normal:Vector3;
	var offset:Float;
	var hit:Bool;
}

typedef B2ShapeHit = {
	var point:Vector3;
	var normal:Vector3;
	var fraction:Float;
	var iterations:Int;
}

typedef B2CastHit = {
	var shape:haxe.extern.EitherType<B2ShapeInfo, B2FixtureInfo>;
	var ?fixture:B2FixtureInfo;
	var point:Vector3;
	var normal:Vector3;
	var fraction:Float;
	var ?node_visits:Int;
	var ?leaf_visits:Int;
}

typedef B2QueryStats = {
	var node_visits:Int;
	var leaf_visits:Int;
}

@:multiReturn extern final class B2ChainResult {
	var chain:B2Chain;
	var segments:LuaArray<B2ShapeInfo>;
}

@:multiReturn extern final class B2CastResult {
	var hits:LuaArray<B2CastHit>;
	var stats:B2QueryStats;
}

@:multiReturn extern final class B2OverlapResult {
	var hits:LuaArray<haxe.extern.EitherType<B2ShapeInfo, B2FixtureInfo>>;
	var stats:B2QueryStats;
}

@:multiReturn extern final class B2ConstraintTuning {
	var hertz:Float;
	var dampingRatio:Float;
}

typedef B2Profile = {
	var step:Float;
	var pairs:Float;
	var collide:Float;
	var solve:Float;
	var solver_setup:Float;
	var constraints:Float;
	var prepare_constraints:Float;
	var integrate_velocities:Float;
	var warm_start:Float;
	var solve_impulses:Float;
	var integrate_positions:Float;
	var relax_impulses:Float;
	var restitution:Float;
	var store_impulses:Float;
	var split_islands:Float;
	var transforms:Float;
	var hit_events:Float;
	var refit:Float;
	var bullets:Float;
	var sleep_islands:Float;
	var sensors:Float;
}

typedef B2Counters = {
	var body_count:Int;
	var shape_count:Int;
	var contact_count:Int;
	var joint_count:Int;
	var island_count:Int;
	var stack_used:Int;
	var static_tree_height:Int;
	var tree_height:Int;
	var byte_count:Int;
	var task_count:Int;
	var color_counts:LuaArray<Int>;
}

/** Box2D v3 uses local frames. Box2D v2 uses local anchors, axes and reference angles. **/
typedef B2DistanceJointDefinition = {
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?local_frame_a:B2LocalFrame;
	var ?local_frame_b:B2LocalFrame;
	var ?length:Float;
	var ?min_length:Float;
	var ?max_length:Float;
	var ?enable_spring:Bool;
	var ?hertz:Float;
	var ?frequency:Float;
	var ?damping_ratio:Float;
	var ?damping:Float;
	var ?enable_limit:Bool;
	var ?enable_motor:Bool;
	var ?max_motor_force:Float;
	var ?motor_speed:Float;
	var ?collide_connected:Bool;
}

typedef B2MouseJointDefinition = {
	var ?target:Vector3;
	var ?max_force:Float;
	var ?hertz:Float;
	var ?frequency:Float;
	var ?damping_ratio:Float;
	var ?damping:Float;
	var ?collide_connected:Bool;
}

typedef B2PrismaticJointDefinition = {
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?local_frame_a:B2LocalFrame;
	var ?local_frame_b:B2LocalFrame;
	var ?local_axis_a:Vector3;
	var ?reference_angle:Float;
	var ?enable_spring:Bool;
	var ?hertz:Float;
	var ?frequency:Float;
	var ?damping_ratio:Float;
	var ?damping:Float;
	var ?enable_limit:Bool;
	var ?lower_translation:Float;
	var ?upper_translation:Float;
	var ?enable_motor:Bool;
	var ?max_motor_force:Float;
	var ?motor_speed:Float;
	var ?collide_connected:Bool;
}

typedef B2RevoluteJointDefinition = {
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?local_frame_a:B2LocalFrame;
	var ?local_frame_b:B2LocalFrame;
	var ?reference_angle:Float;
	var ?enable_spring:Bool;
	var ?hertz:Float;
	var ?frequency:Float;
	var ?damping_ratio:Float;
	var ?damping:Float;
	var ?enable_limit:Bool;
	var ?lower_angle:Float;
	var ?upper_angle:Float;
	var ?enable_motor:Bool;
	var ?max_motor_torque:Float;
	var ?motor_speed:Float;
	var ?collide_connected:Bool;
}

typedef B2WeldJointDefinition = {
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?local_frame_a:B2LocalFrame;
	var ?local_frame_b:B2LocalFrame;
	var ?reference_angle:Float;
	var ?hertz:Float;
	var ?frequency:Float;
	var ?damping_ratio:Float;
	var ?damping:Float;
	var ?linear_hertz:Float;
	var ?angular_hertz:Float;
	var ?linear_damping_ratio:Float;
	var ?angular_damping_ratio:Float;
	var ?collide_connected:Bool;
}

typedef B2WheelJointDefinition = {
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?local_frame_a:B2LocalFrame;
	var ?local_frame_b:B2LocalFrame;
	var ?local_axis_a:Vector3;
	var ?enable_spring:Bool;
	var ?hertz:Float;
	var ?frequency:Float;
	var ?damping_ratio:Float;
	var ?damping:Float;
	var ?enable_limit:Bool;
	var ?lower_translation:Float;
	var ?upper_translation:Float;
	var ?enable_motor:Bool;
	var ?max_motor_torque:Float;
	var ?motor_speed:Float;
	var ?collide_connected:Bool;
}

typedef B2FrictionJointDefinition = {
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?max_force:Float;
	var ?max_torque:Float;
	var ?collide_connected:Bool;
}

typedef B2RopeJointDefinition = {
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?max_length:Float;
	var ?collide_connected:Bool;
}

typedef B2PulleyJointDefinition = {
	var ?ground_anchor_a:Vector3;
	var ?ground_anchor_b:Vector3;
	var ?local_anchor_a:Vector3;
	var ?local_anchor_b:Vector3;
	var ?length_a:Float;
	var ?length_b:Float;
	var ?ratio:Float;
	var ?collide_connected:Bool;
}

typedef B2GearJointDefinition = {
	var ?ratio:Float;
	var ?collide_connected:Bool;
}

typedef B2MotorJointDefinition = {
	var ?local_frame_a:B2LocalFrame;
	var ?local_frame_b:B2LocalFrame;
	var ?linear_velocity:Vector3;
	var ?angular_velocity:Float;
	var ?max_velocity_force:Float;
	var ?max_velocity_torque:Float;
	var ?linear_hertz:Float;
	var ?linear_damping_ratio:Float;
	var ?max_spring_force:Float;
	var ?angular_hertz:Float;
	var ?angular_damping_ratio:Float;
	var ?max_spring_torque:Float;
	var ?collide_connected:Bool;
}

typedef B2FilterJointDefinition = {
}
