package defold;

import defold.types.*;
import defold.types.util.LuaArray;
import defold.Font.TextLayoutObject;
import defold.Font.TextCurveKnot;
import defold.Font.TextCurveOptions;

@:publicFields
class LabelMessages {
    /** The pointer entered a link. **/
    static var text_object_hovered(default, never) = new Message<LabelTextObjectEvent>("text_object_hovered");
    /** The pointer left a link. **/
    static var text_object_unhovered(default, never) = new Message<LabelTextObjectEvent>("text_object_unhovered");
    /** A link was clicked. **/
    static var text_object_clicked(default, never) = new Message<LabelTextObjectEvent>("text_object_clicked");
}

typedef LabelTextObjectEvent = {
    var id:Hash;
    var type:Hash;
    var src:String;
}

/** *
 * Functions to manipulate a label component.
 *
 * See `LabelProperties` for related properties.
* */
@:native("_G.label")
extern final class Label
{
    /**
     * Returns the links and sprites in the current layout in source order.
     * Sprites reserve their explicit dimensions or a one-em square.
    **/
    @:native('get_layout_objects')
    static function getLayoutObjects(url:HashOrStringOrUrl):LuaArray<TextLayoutObject>;

    /**
     * Maps text onto a local-space cubic Bézier curve using at least two ordered knots.
     * The curve overrides arc and size. Line Break wraps at its length.
     * Each call copies the knots. Pass null to restore arc or textbox layout.
    **/
    @:native('set_curve')
    static function setCurve(url:HashOrStringOrUrl, knots:Null<LuaArray<TextCurveKnot>>, ?options:TextCurveOptions):Void;


    /**     *
     * Gets the text from a label component
     *
     * @return the label text
    * */
    @:pure
    @:native('get_text')
    @:deprecated("Use Go.get with LabelProperties.text.")
    static function getText(url:HashOrStringOrUrl): String;

    /**     *
     * Set the text for a label.
     *
     * @param url the label that should have a constant set
     * @param text the text
    * */
    @:native('set_text')
    @:deprecated("Use Go.set with LabelProperties.text.")
    static function setText(url:HashOrStringOrUrl, text:String):Void;
}

/** *
 * Properties related to the `Label` module.
* */
@:publicFields
class LabelProperties
{
    /** Signed radius from the object origin to the first text baseline. **/
    static var arc_radius(default, never) = new Property<Float>("arc_radius");

    /** Arc angle in degrees. Zero disables the arc, 360 forms a full circle. **/
    static var arc_angle(default, never) = new Property<Float>("arc_angle");

    /** Label text, including rich-text markup. Ampersands are literal unless part of a supported escape. **/
    static var text(default, never) = new Property<String>("text");

    /**     *
     * The color of the label.
    * */
    static var color(default, never) = new Property<Vector4>("color");

    /**     *
     * The outline color of the label.
    * */
    static var outline(default, never) = new Property<Vector4>("outline");

    /**     *
     * The vector scale of the label.
    * */
    static var scale(default, never) = new Property<Vector3>("scale");

    /**     *
     * The uniform scale of the label.
    * */
    static var scale_uniform(default, never) = new Property<Float>("scale"); // added by hand for clarity

    /**     *
     * The shadow color of the label.
    * */
    static var shadow(default, never) = new Property<Vector4>("shadow");

    /**     *
     * Returns the size of the label. The size will constrain the text if line break is enabled
    * */
    static var size(default, never) = new Property<Vector3>("size");

    /**     *
     * The leading of the label. This value is used to scale the line spacing of text.
    * */
    static var leading(default, never) = new Property<Float>("leading");

    /**     *
     * The tracking of the label. This value is used to adjust the vertical spacing of characters in the text.
    * */
    static var tracking(default, never) = new Property<Float>("tracking");

    /**     *
     * The line break of the label. This value is used to adjust the vertical spacing of characters in the text.
    * */
    static var line_break(default, never) = new Property<Bool>("line_break");
}
