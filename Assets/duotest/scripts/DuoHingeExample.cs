using System.Text;
using TMPro;
using UnityEngine;

namespace DuoHinge.Example
{
    public class DuoTest : MonoBehaviour
    {
        [SerializeField] private TextMeshProUGUI _displayElement;

        private void Start()
        {
            DuoHinge._Init();
        }

        private void Update()
        {
            StringBuilder sb = new StringBuilder();
            DuoHingeStatus status = (DuoHingeStatus)DuoHinge._GetDuoHingeStatus();
            DuoFoldRect rect = DuoHinge._GetDuoFoldRegion();
            float angle = DuoHinge._GetDuoHingeAngle() * Mathf.Rad2Deg;

            sb.Append("Hinge Status: " + status);
            sb.Append("\n");
            sb.Append("Hinge Angle: " + angle);
            sb.Append("\nDuo Fold Rect Info:\n");
            sb.Append(rect);
            _displayElement.text = sb.ToString();
            sb.Clear();
        }
    }
}