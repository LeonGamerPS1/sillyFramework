package sillyframework.util;

import cpp.vm.Gc;

class MemoryUtil
{
	public static function getMemoryFloatReserved():Float
	{
		return Gc.memInfo(Gc.MEM_INFO_RESERVED) * 1.0;
	}

	public static function getMemoryFloatUsage():Float
	{
		return Gc.memInfo(Gc.MEM_INFO_USAGE) * 1.0;
	}

	public static function getMemoryFloatCurrent():Float
	{
		return Gc.memInfo(Gc.MEM_INFO_CURRENT) * 1.0;
	}

	public static function getMemoryFloatLarge():Float
	{
		return Gc.memInfo(Gc.MEM_INFO_LARGE) * 1.0;
	}
}
