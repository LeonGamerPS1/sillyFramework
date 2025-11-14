package;

import sillyframework.Global;
import sillyframework.obj.Sprite;
import sillyframework.obj.Basic;
import sillyframework.obj.Box;
import sillyframework.State;

class Test extends State
{
	var bfIcon:Sprite = new Sprite(0,0,'assets/images/icon-bf.png');
	public override function create()
	{
		super.create();
	
		bfIcon.antialiasing = TextureFilter.BILINEAR;
		add(bfIcon);
		bfIcon.angle = 0;
		bfIcon.parallax.x =  1;

	}

	override function update(elapsed:Float) {
		bfIcon.x += 2;
	}
}
