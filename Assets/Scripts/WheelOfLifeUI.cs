using System;
using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class WheelOfLifeUI : MonoBehaviour
{
    [SerializeField] private Image background;
    [SerializeField] private Transform center;
    [SerializeField] private Transform pointer;
    [SerializeField] private Transform pointerDecorations;
    [SerializeField] private TextMeshProUGUI factorTxt;
    [SerializeField] private Transform factors;
    [SerializeField] private WheelFactor factorPrefab;
    [SerializeField] private float distanceFromCenter = 169f; // in pixels
    [SerializeField] private Button spinBtn;
    private string wheelChoice;
    private float minStartSpeed = 800f;
    private float maxStartSpeed = 1500f;
    private float deceleration = 300f;
    private float currentSpeed = 0f;
    private bool isSpinning = false;
    private int numberOfFactors = 5;

    public void SetWheelChoice(string choice)
    {
        wheelChoice = choice;
        factorTxt.text = wheelChoice;
    }

    // Update is called once per frame
    void Update()
    {
        if (isSpinning)
        {
            // rotate smoothly using degrees per second / Negative = clockwise
            factors.Rotate(0f, 0f, -currentSpeed * Time.deltaTime);

            // gradually slow down the speed
            currentSpeed -= deceleration * Time.deltaTime;
            if (currentSpeed <= 0)
            {
                isSpinning = false;
                currentSpeed = 0f;
                Debug.Log("Stopped spining !Choice: " + wheelChoice);
                GameManager.Instance.GetDialogueEvents().WheelSpinnedChoice(wheelChoice);
                wheelChoice = "";
            }
        }
    }

    public void BuildUI()
    {
        // background, center, text, pointer, spin btn, decoration: just activate them: always same position
        background.gameObject.SetActive(true);
        center.gameObject.SetActive(true);
        pointer.gameObject.SetActive(true);
        pointerDecorations.gameObject.SetActive(true);
        factorTxt.gameObject.SetActive(true);
        spinBtn.gameObject.SetActive(true);

        // rebuild factors: factors get deactivated after 3 tries, so wheels elements will
        // either not be able to pick from the deactivate ones, but this may cause the player to
        // spin the wheel many times until something actually sticks or 
        // remove deactivated factors from the wheel
        BuildFactorsUI();
    }

    private void BuildFactorsUI()
    {
        // clear up previous objects
        foreach (Transform child in factors)
        {
            Destroy(child.gameObject);
        }

        // get number of active factors
        int activeFactors = GameManager.Instance.GetCountFactorsActive();
        if (activeFactors <= 0)
        {
            activeFactors = numberOfFactors;
        }

        // angleStep per factor in radiants
        // 2 * PI = 360 degrees circle
        float angleStep = Mathf.PI * 2f / activeFactors;

        Dictionary<LifeFactor, bool> lifeFcators = GameManager.Instance.GetFactorsActive();
        Debug.Log("ACTIVE FACTORS: " + GameManager.Instance.GetCountFactorsActive());
        Debug.Log("ACTIVE FACTORS+: " + activeFactors);

        // create the new factor objects
        int index = 0;
        foreach (var pair in lifeFcators)
        {
            // calculate the new angle
            float currentRad = angleStep * index;
            // turn radiants offset into x, y
            Vector2 factorPos = RadiantsToXY(currentRad) * distanceFromCenter;

            // create a new object under factors Transform
            WheelFactor factor = Instantiate(factorPrefab, factors);
            // initialize life factor + wheel
            factor.Init(pair.Key, this);

            // set RectTransform relative posiion to the center of factors Transform
            factor.GetComponent<RectTransform>().anchoredPosition = factorPos;
            index++;
        }
    }

    private Vector2 RadiantsToXY(float randiants)
    {
        return new Vector2(Mathf.Cos(randiants), Mathf.Sin(randiants));
    }

    public void SpinTheWheel()
    {
        currentSpeed = UnityEngine.Random.Range(minStartSpeed, maxStartSpeed);
        isSpinning = true;
        Debug.Log("Wheel is spining ... ");
        spinBtn.gameObject.SetActive(false);
    }
}
