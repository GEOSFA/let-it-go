using UnityEngine;
using UnityEngine.UI;

public class WheelFactor : MonoBehaviour
{
    [SerializeField] private WheelOfLifeUI wheel;
    [SerializeField] private LifeFactor lifeFactor;
    [SerializeField] private Color32 color;
    [SerializeField] private Color32 onHoverColor;
    private bool active = true;

    public void SetActive(bool active)
    {
        this.active = active;
    }

    public bool GetActive()
    {
        return active;
    }

    void OnTriggerEnter2D(Collider2D collision)
    {
        wheel.SetWheelChoice(lifeFactor.ToString());
        gameObject.GetComponent<Image>().color = onHoverColor;
    }

    void OnTriggerExit2D(Collider2D collision)
    {
        gameObject.GetComponent<Image>().color = color;
    }

    public void Init(LifeFactor lifeFactor, WheelOfLifeUI wheel)
    {
        this.lifeFactor = lifeFactor;
        this.wheel = wheel;
        Image image = gameObject.GetComponent<Image>();
        switch (lifeFactor)
        {
            case LifeFactor.Family:
                color = new Color32(210, 188, 80, 255);
                break;
            case LifeFactor.Career:
                color = new Color32(207, 138, 63, 255);
                break;
            case LifeFactor.Education:
                color = new Color32(86, 164, 90, 255);
                break;
            case LifeFactor.Love:
                color = new Color32(214, 155, 174, 255);
                break;
            case LifeFactor.Friendship:
                color = new Color32(139, 177, 221, 255);
                break;
        }
        image.color = color;
        onHoverColor = new Color32(226, 226, 226, 255);
        RectTransform rect = GetComponent<RectTransform>();
        GetComponent<BoxCollider2D>().size = rect.rect.size;
    }

    // Update is called once per frame
    void Update()
    {

    }
}
