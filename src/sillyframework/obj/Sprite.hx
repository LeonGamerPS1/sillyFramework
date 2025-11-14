package sillyframework.obj;

import raylib.Types.Color;
import raylib.Raylib;
import haxe.Exception;
import raylib.Types.Vector2;
import sillyframework.util.TextureUtil;
import raylib.Types.Texture;
import cpp.ConstCharStar;

/**
 * Texture filter options (antialiasing):
 * FILTER_POINT 0 - Nearest-neighbor (pixelated)
 * FILTER_BILINEAR 1 - Linear interpolation (smooth)
 * FILTER_TRILINEAR 2 - Linear + mipmaps (smoother when scaled down)
 * FILTER_ANISOTROPIC_4X 3 - 4x anisotropic filtering
 * FILTER_ANISOTROPIC_8X 4 - 8x anisotropic filtering
 * FILTER_ANISOTROPIC_16X 5 - 16x anisotropic filtering
 */
enum abstract TextureFilter(Int) from Int to Int
{
	var POINT = 0;
	var BILINEAR = 1;
	var TRILINEAR = 2;
	var ANISOTROPIC_4X = 3;
	var ANISOTROPIC_8X = 4;
	var ANISOTROPIC_16X = 5;
}

class Sprite extends Box
{
	private var renderTex:Texture;

	public var offset:Vector2;
	public var origin:Vector2;
	public var scale:Vector2;
	public var parallax:Vector2;

	public var angle:Single = 0;
	public var alpha:Single = 1;

	public var tint:Color;

	public static var drawCalls:Int = 0;

	/**
	 * Texture filter constants:
	 * # FILTER_POINT                   0 - Nearest-neighbor (pixelated)
	 * # FILTER_BILINEAR                1 - Linear interpolation (smooth)
	 * # FILTER_TRILINEAR              2 - Linear + mipmaps (smoother when scaled down)
	 * # FILTER_ANISOTROPIC_4X         3 - 4x anisotropic filtering
	 * # FILTER_ANISOTROPIC_8X        4 - 8x anisotropic filtering
	 * # FILTER_ANISOTROPIC_16X       5 - 16x anisotropic filtering
	 */
	public var antialiasing:TextureFilter = POINT;

	public function new(x:Float = 0, y:Float = 0, ?texture:String)
	{
		super(x, y);
		offset = new Vector2(0, 0);
		origin = new Vector2(0, 0);
		scale = new Vector2(1, 1);
		parallax = new Vector2(1, 1);
		tint = Raylib.WHITE;
		if (texture != null)
			loadTex(texture);
	}

	function loadTex(texture:String)
	{
		renderTex = TextureUtil.getTexture(texture);
		if (renderTex != null)
		{
			width = renderTex.width;
			height = renderTex.height;
			offset.x = origin.x = width / 2;
			offset.y = origin.y = height / 2;
		}
		else
		{
			trace(this + ': Failed to load Texture of ID $texture');
		}
	}

	override function draw()
	{
		if (cameras == null)
			cameras = [Global.camera];
		var drawCams:Array<Camera> = cameras;

		for (camera in drawCams)
		{
			if (camera == null || !isOnScreenDraw(camera) || !canDraw || alpha == 0 || alpha < 0 || renderTex == null)
				continue;
			Raylib.BeginMode2D(camera.getRaw());
			drawOnCamera(camera);
			Raylib.EndMode2D();
		}
	}

	override function isOnScreenDraw(?cam:Camera):Bool
        {
            if (cam == null || renderTex == null)
                return false;
        
            var rawCam = cam.getRaw();
        
            // Step 1: Sprite position relative to camera + parallax
            var drawX = (x - rawCam.target.x) * parallax.x + rawCam.offset.x + offset.x - origin.x;
            var drawY = (y - rawCam.target.y) * parallax.y + rawCam.offset.y + offset.y - origin.y;
        
            // Step 2: Scaled sprite size
            var w = renderTex.width * scale.x;
            var h = renderTex.height * scale.y;
        
            // Step 3: Check against screen bounds
            return drawX + w > 0 &&
                   drawX < Global.width &&
                   drawY + h > 0 &&
                   drawY < Global.height;
        }
        

	public function drawOnCamera(cam:Camera)
	{
		if (cam == null || renderTex == null)
			return;

		// Set texture filter
		Raylib.SetTextureFilter(renderTex, antialiasing);

		var rawCam = cam.getRaw();
		// Calculate parallaxed position
		var drawX = (x - rawCam.target.x) * parallax.x + rawCam.offset.x;
		var drawY = (y - rawCam.target.y) * parallax.y + rawCam.offset.y;

		// Apply offset and origin
		drawX += offset.x;
		drawY += offset.y;

		TextureUtil.DrawTextureScaledOrigin(renderTex, {x: drawX, y: drawY}, scale, origin, angle, tint);
		drawCalls++;
	}
}
