package sillyframework;

import raylib.Raylib;
import sillyframework.Engine;

class Global
{
	public static var cameras:Array<Camera> = [];
	public static var camera(default, null):Camera;
	public static var state:State;

	public static var width(default, null):Int;
	public static var height(default, null):Int;

	public static function setSize(w:Int, h:Int):Void
	{
		width = w;
		height = h;
	}

	public static function resetCameras(cam:Camera)
	{
		for (cam in cameras)
		{
			cam.destroy();
			cameras.remove(cam);
			cam = null;
		}
		cameras.push(cam);
		Global.camera = cam;
	}

	public static function addCamera(cam:Camera)
	{
		if (!cameras.contains(cam))
			cameras.push(cam);
		return cam;
	}

	public static function switchState(stateClass:Class<State>, ...args:Array<Dynamic>)
	{
		args ??= [];
		if (state != null)
			state.dispose();
		state = null;

		resetCameras(new Camera());
		state = Type.createInstance(stateClass, args);
		state.cameras = [camera];
		state.create();
	}
}
