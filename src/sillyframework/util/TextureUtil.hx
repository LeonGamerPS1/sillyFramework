package sillyframework.util;

import raylib.Types.Rectangle;
import raylib.Types.Color;
import raylib.Types.Vector2;
import raylib.Types.Vector2;
import raylib.Types.Vector2;
import haxe.ds.StringMap;
import raylib.Raylib;
import sys.FileSystem;
import cpp.ConstCharStar;
import raylib.Types.Image;
import raylib.Types.Texture;

class TextureUtil
{
	static var __cacheImage:StringMap<Image> = new StringMap<Image>();
	static var __cacheTexture:StringMap<Texture> = new StringMap<Texture>();

	public static function getTexture(path:String)
	{
		if (__cacheTexture.exists(path))
			return __cacheTexture.get(path);

		if (FileSystem.exists(path))
		{
			var texture:Texture = Raylib.LoadTexture(path);
			__cacheTexture.set(path, texture);
			return texture;
		}
		return null;
	}

	public static function getImage(path:String)
	{
		if (__cacheImage.exists(path))
			return __cacheImage.get(path);

		if (FileSystem.exists(path))
		{
			var Image:Image = Raylib.LoadImage(path);
			__cacheImage.set(path, Image);
			return Image;
		}
		return null;
	}

	public static inline function DrawTextureScaledOrigin(texture:Texture, position:{x:Single, y:Single}, scale:Vector2, origin:Vector2, rotation:Float,
			tint:Color)
	{
		var source:Rectangle = new Rectangle(0, 0, texture.width, texture.height);
		var dest:Rectangle = new Rectangle(position.x, position.y, texture.width * scale.x, texture.height * scale.y);
	
		Raylib.DrawTexturePro(texture, source, dest, origin, rotation, tint);
	}
}
