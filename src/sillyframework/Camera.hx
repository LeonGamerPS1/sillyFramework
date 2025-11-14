package sillyframework;

import raylib.Types.Vector2Impl;
import raylib.Types.Camera2D;

class Camera
{
	public var __cam2d__:Camera2D;

	public function new(x:Float = 0, y:Float = 0, zoom:Float = 1)
	{
		__cam2d__ = new Camera2D();
		__cam2d__.target = new Vector2Impl();
		__cam2d__.offset = new Vector2Impl();
		__cam2d__.target.x = __cam2d__.target.y = 0;
		__cam2d__.offset.x = __cam2d__.offset.y = 0;
		__cam2d__.rotation = 0;
		__cam2d__.zoom = zoom;
	}

	// Properties for easy access
	public var x(get, set):Float;
	public var y(get, set):Float;
	public var zoom(get, set):Float;
	public var rotation(get, set):Float;

	// Getters
	private function get_x():Float
		return __cam2d__.target.x;

	private function get_y():Float
		return __cam2d__.target.y;

	private function get_zoom():Float
		return __cam2d__.zoom;

	private function get_rotation():Float
		return __cam2d__.rotation;

	// Setters
	private function set_x(value:Float):Float
	{
		__cam2d__.target.x = value;
		return value;
	}

	private function set_y(value:Float):Float
	{
		__cam2d__.target.y = value;
		return value;
	}

	private function set_zoom(value:Float):Float
	{
		__cam2d__.zoom = value;
		return value;
	}

	private function set_rotation(value:Float):Float
	{
		__cam2d__.rotation = value;
		return value;
	}

	// Move camera relative to current position
	public function moveOffset(dx:Float, dy:Float):Void
	{
		__cam2d__.offset.x = dx;
		__cam2d__.offset.y = dy;
	}

	public function moveTarget(dx:Float, dy:Float):Void
	{
		__cam2d__.target.x = dx;
		__cam2d__.target.y = dy;
	}

	// Get raw Camera2D for BeginMode2D
	public function getRaw():Camera2D
	{
		return __cam2d__;
	}

	public function destroy()
	{
		__cam2d__ = null;
	}
}
