package sillyframework.obj;

class Basic
{
	var canUpdate:Bool = true;
	var canDraw:Bool = true;
	

	public var cameras:Array<Camera> = [];

	public function new()
	{
	}

	public function dispose()
	{
		cameras = null;
	}

	public function draw()
	{
		
	}

	public function update(dt:Float)
	{

	}

	public function isOnScreenDraw(?cam:Camera):Bool
	{
		return true;
	}

	public function isOnScreenUpdate(?cam:Camera):Bool
	{
		return true;
	}
}
