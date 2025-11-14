package sillyframework.obj;

class Box extends Basic
{
	public var x:Float;
	public var y:Float;
	public var width:Float;
	public var height:Float;

	public function new(x:Float = 0, y:Float = 0, width:Float = 32, height:Float = 32)
	{
		super();
		this.x = x;
		this.y = y;
		this.width = width;
		this.height = height;
	}

	override public function isOnScreenDraw(?cam:Camera):Bool
	{
		return true;
	}

	override public function isOnScreenUpdate(?cam:Camera):Bool
	{
		return isOnScreenDraw(cam);
	}
}
