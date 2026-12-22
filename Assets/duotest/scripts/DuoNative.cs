using System.Runtime.InteropServices;
using System.Text;
using UnityEngine;
using UnityEngine.UI;

namespace duotest
{
    public class DuoTest : MonoBehaviour
    {
        [DllImport("__Internal")]
        public static extern void _Init();

        [DllImport("__Internal")]
        public static extern float _GetDuoHingeAngle();

        [DllImport("__Internal")]
        public static extern int _GetDuoHingeStatus();

        [DllImport("__Internal")]
        public static extern DuoFoldRect _GetDuoFoldRegion();

        [SerializeField] private Text _displayElement;

        private void Awake()
        {
            _Init();
        }

        private void Update()
        {
            StringBuilder sb = new StringBuilder();
            DuoHingeStatus status = (DuoHingeStatus)_GetDuoHingeStatus();
            float angle = _GetDuoHingeAngle() * Mathf.Rad2Deg;

            sb.Append("Hinge Status: " + status);
            sb.Append("\n");
            sb.Append("Hinge Angle: " + angle);
            _displayElement.text = sb.ToString();
            sb.Clear();
        }
    }
}