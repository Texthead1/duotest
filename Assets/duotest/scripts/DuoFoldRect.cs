using System.Runtime.InteropServices;

namespace duotest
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
    }
}