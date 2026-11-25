using System;
using TMPro;
using Unity.VisualScripting;
using UnityEngine;
using UnityEngine.UI;

public class WheelOfLifeUI : MonoBehaviour
{
    [SerializeField] private TextMeshProUGUI factorTxt;
    [SerializeField] private Transform factors;
    [SerializeField] private Button spinBtn;
    private string wheelChoice;
    private float minStartSpeed = 800f;
    private float maxStartSpeed = 1500f;
    private float deceleration = 300f;
    private float currentSpeed = 0f;
    private bool isSpinning = false;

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
            }
        }
    }

    public void SpinTheWheel()
    {
        currentSpeed = UnityEngine.Random.Range(minStartSpeed, maxStartSpeed);
        isSpinning = true;
        Debug.Log("Wheel is spining ... ");
        spinBtn.gameObject.SetActive(false);
    }
}
