using System.Runtime.InteropServices;

namespace DuoHinge
{
    [StructLayout(LayoutKind.Sequential)]
    public struct DuoFoldRect
    {
        public float x;
        public float y;
        public float width;
        public float height;
        [MarshalAs(UnmanagedType.U1)]
        public bool isActive;

        public override readonly string ToString() => $"x: {x}\ny: {y}\nwidth: {width}\nheight: {height}\nisActive: {isActive}";
    }
}