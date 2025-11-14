package sillyframework.obj;

class TypedGroup<T:Basic> extends Basic
{
	public var members:Array<T> = [];

	public function new()
	{
		super();
	}

	override function dispose()
	{
		super.dispose();
		for (member in members)
		{
			if (member != null)
				member.dispose();
			remove(member);
		}
	}

	public function remove(m:T)
	{
		members.remove(m);
	}

	public function add(m:T)
	{
		if (!members.contains(m))
			members.push(m);
	}

	public function insert(index:Int, m:T)
	{
		members.insert(index, m);
	}

	override function draw()
	{
		for (member in members)
			if (member != null && member.canDraw)
			{
				if (member.cameras == null || member.cameras.length < 1)
					member.cameras = cameras.copy();
				member.draw();
			}
	}

	

	override function update(elapsed:Float)
	{
		for (member in members)
			if (member != null && member.canUpdate)
				member.update(elapsed);
	}
}
