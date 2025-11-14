package sillyframework;

import sillyframework.obj.Sprite;
import cpp.vm.Gc;
import sillyframework.util.MemoryUtil;
import sillyframework.util.StringUtil;
import raylib.Types.Color;
import raylib.Raylib;

class Engine
{
	static var curMem(default, null):Float;
	static var peakMem(default, null):Float;
	public static var elapsed(default, null):Float = 0;
	static var _smoothedElapsed:Float = 0;

	public static function startLoop(width:Int = 640, height:Int = 480, FPS:Float = 64, State:Class<State>)
	{
		Global.setSize(width, height);
		elapsed = 1 / FPS; // reasonable initial guess
		_smoothedElapsed = elapsed;
		FPSFontColor = Raylib.WHITE;

		Raylib.InitWindow(width, height, "SillyFramework");
		Raylib.SetTargetFPS(Math.floor(FPS));

		if (State != null)
			Global.switchState(State);
		Gc.run(true);
		while (!Raylib.WindowShouldClose())
		{
			update();
			render();

			#if HXCPP_TRACY
			cpp.vm.tracy.TracyProfiler.frameMark();
			#end
		}

		Gc.run(true);
		Raylib.CloseWindow();
	}

	static function update()
	{
		curMem = MemoryUtil.getMemoryFloatReserved();
		if (curMem > peakMem)
			peakMem = curMem;

		// Get frame time and smooth it slightly to reduce spikes
		var frameTime = Raylib.GetFrameTime();
		_smoothedElapsed += (frameTime - _smoothedElapsed) * 0.25; // simple smoothing
		elapsed = _smoothedElapsed;

		if (Global.state != null)
			Global.state.update(elapsed);
	}

	public static var drawFPS:Bool = true;
	public static var FPSFontSize:Int = 15;
	public static var FPSFontColor:Color;

	public static var drawCalls:Int = 0;

	static function render()
	{
		Raylib.ClearBackground(Raylib.BLACK);
		Raylib.BeginDrawing();

		drawCalls = Sprite.drawCalls;
		Sprite.drawCalls = 0;
		if (Global.state != null)
			Global.state.draw();

		if (drawFPS)
		{
			var curMemStr:String = StringUtil.formatBytes(curMem);
			var peakMemStr:String = StringUtil.formatBytes(peakMem);
			Raylib.DrawText("FPS: " + Std.int(1 / elapsed), 10, 10, FPSFontSize, FPSFontColor);
			Raylib.DrawText('Memory: $curMemStr / $peakMemStr', 10, 10 + FPSFontSize, FPSFontSize, FPSFontColor);
			Raylib.DrawText('DrawCalls (Estimated): $drawCalls', 10, 10 + FPSFontSize * 2, FPSFontSize, FPSFontColor);
		}

		Raylib.EndDrawing();
	}
}
