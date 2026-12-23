using System.Runtime.InteropServices;

namespace DuoHinge
{
    public static class DuoHinge
    {
        [DllImport("__Internal")]
        public static extern void _Init();

        [DllImport("__Internal")]
        public static extern float _GetDuoHingeAngle();

        [DllImport("__Internal")]
        public static extern int _GetDuoHingeStatus();

        [DllImport("__Internal")]
        public static extern DuoFoldRect _GetDuoFoldRegion();
    }
}