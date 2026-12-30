package defold;

import defold.types.util.LuaArray;
import defold.types.BufferData;
import defold.types.BufferStream;
import defold.types.HashOrString;

@:multiReturn extern final class BufferMetadata {
    var values:Null<LuaArray<Float>>;
    var type:Null<BufferStreamType>;
}

/** *
 * Functions for manipulating buffers and streams.
* */
@:native("_G.buffer")
extern final class Buffer
{
    /** Sets numeric metadata. Updates must use the original element count and type. **/
    @:native('set_metadata')
    static function setMetadata(buffer:defold.types.Buffer, name:HashOrString, values:LuaArray<Float>, type:BufferStreamType):Void;

    /** Returns the metadata values and type, both null if the entry is missing. **/
    @:native('get_metadata')
    static function getMetadata(buffer:defold.types.Buffer, name:HashOrString):BufferMetadata;

    /**     *
     * Copy all data streams from one buffer to another, element wise.
     *
     * Each of the source streams must have a matching stream in the
     * destination buffer. The streams must match in both type and size.
     * The source and destination buffer can be the same.
     *
     * @param dst the destination buffer
     * @param dstoffset the offset to start copying data to
     * @param src the source data buffer
     * @param srcoffset the offset to start copying data from
     * @param count the number of elements to copy
    * */
    @:native('copy_buffer')
    static function copyBuffer(dst:defold.types.Buffer, dstoffset:Int, src:defold.types.Buffer, srcoffset:Int, count:Int):Void;

    /**     *
     * Copy a specified amount of data from one stream to another.
     *
     * The value type and size must match between source and destination streams.
     * The source and destination streams can be the same.
     *
     * @param dst the destination stream
     * @param dstoffset the offset to start copying data to (measured in value type)
     * @param src the source data stream
     * @param srcoffset the offset to start copying data from (measured in value type)
     * @param count the number of values to copy (measured in value type)
    * */
    @:native('copy_stream')
    static function copyStream(dst:BufferStream, dstoffset:Int, src:BufferStream, srcoffset:Int, count:Int):Void;

    /**     *
     * Create a new data buffer containing a specified set of streams. A data buffer
     * can contain one or more streams with typed data. This is useful for managing
     * compound data, for instance a vertex buffer could contain separate streams for
     * vertex position, color, normal etc.
     *
     * @param element_count The number of elements the buffer should hold
     * @param declaration A table where each entry (table) describes a stream
    * */
    static function create(element_count:Int, declaration:LuaArray<BufferStreamDeclaration>):defold.types.Buffer;

    /**     *
     * Get a copy of all the bytes from a specified stream as a Lua string.
     *
     * @param buffer the source buffer
     * @param stream_name the name of the stream
     * @return the buffer data as a Lua string
    * */
    @:native('get_bytes')
    static function getBytes(buffer:defold.types.Buffer, ?stream_name:HashOrString):BufferData;

    /**     *
     * Get a specified stream from a buffer.
     *
     * @param buffer the buffer to get the stream from
     * @param stream_name the stream name
     * @return the data stream
    * */
    @:native('get_stream')
    static function getStream(buffer:defold.types.Buffer, stream_name:HashOrString):BufferStream;
}

/** *
 * Structure for buffer stream declaration used in `Buffer.create`.
* */
typedef BufferStreamDeclaration =
{
    /**     *
     * The name of the stream.
    * */
    var name:HashOrString;

    /**     *
     * The data type of the stream.
    * */
    var type:BufferStreamType;

    /**     *
     * The number of values each element should hold.
    * */
    var count:Int;
}

@:native("_G.buffer")
extern enum abstract BufferStreamType(Int)
{
    /**     *
     * Float, single precision, 4 bytes
    * */
    @:native('VALUE_TYPE_FLOAT32')
    var Float32;

    /**     *
     * Signed integer, 2 bytes
    * */
    @:native('VALUE_TYPE_INT16')
    var Int16;

    /**     *
     * Signed integer, 4 bytes
    * */
    @:native('VALUE_TYPE_INT32')
    var Int32;

    /**     *
     * Signed integer, 8 bytes
    * */
    @:native('VALUE_TYPE_INT64')
    var Int64;

    /**     *
     * Signed integer, 1 byte
    * */
    @:native('VALUE_TYPE_INT8')
    var Int8;

    /**     *
     * Unsigned integer, 2 bytes
    * */
    @:native('VALUE_TYPE_UINT16')
    var Uint16;

    /**     *
     * Unsigned integer, 4 bytes
    * */
    @:native('VALUE_TYPE_UINT32')
    var Uint32;

    /**     *
     * Unsigned integer, 8 bytes
    * */
    @:native('VALUE_TYPE_UINT64')
    var Uint64;

    /**     *
     * Unsigned integer, 1 byte
    * */
    @:native('VALUE_TYPE_UINT8')
    var Uint8;
}
