using UnityEngine;
using UnityEngine.UI;

public class WheelFactor : MonoBehaviour
{
    [SerializeField] private WheelOfLifeUI wheel;
    [SerializeField] private LifeFactor lifeFactor;
    [SerializeField] private Color color;
    [SerializeField] private Color onHoverColor;

    void OnTriggerEnter2D(Collider2D collision)
    {
        wheel.SetWheelChoice(lifeFactor.ToString());
        gameObject.GetComponent<Image>().color = onHoverColor;
    }

    void OnTriggerExit2D(Collider2D collision)
    {
        gameObject.GetComponent<Image>().color = color;
    }

    // Start is called once before the first execution of Update after the MonoBehaviour is created
    void Start()
    {
        color = gameObject.GetComponent<Image>().color;
    }

    // Update is called once per frame
    void Update()
    {

    }
}
