using Ink.Runtime;
using TMPro;
using UnityEngine;
using UnityEngine.UI;
using System.Collections.Generic;

public abstract class ChoiceDialogueUIManager : DialogueUIManager
{
    [SerializeField] protected Transform choicesTransform;
    [SerializeField] protected GameObject choiceBtnPrefab;
    [SerializeField] protected Transform continueBtnIndication;

    void OnEnable()
    {
        GameManager.Instance.GetDialogueEvents().onEnterChoiceSpace += BuildChoices;
    }

    void OnDisable()
    {
        GameManager.Instance.GetDialogueEvents().onEnterChoiceSpace -= BuildChoices;
    }

    protected virtual void BuildChoices(List<Choice> choices)
    {
        HideChoices();
        if (choicesTransform != null)
        {
            choicesTransform.gameObject.SetActive(true);
            foreach (Choice choice in choices)
            {
                GameObject btnObj = Instantiate(choiceBtnPrefab, choicesTransform);
                TextMeshProUGUI label = btnObj.GetComponentInChildren<TextMeshProUGUI>();
                if (label != null)
                {
                    label.text = choice.text;
                }
                Button btn = btnObj.GetComponent<Button>();
                btn.onClick.AddListener(() => OnChoiceSelected(choice.index, choice.text));
            }
        }
        Debug.Log("CHOICES CREATED");
        if (continueBtnIndication != null)
        {
            continueBtnIndication.gameObject.SetActive(false);
        }
    }

    protected virtual void OnChoiceSelected(int choiceIndex, string choiceTxt)
    {
        Debug.Log("CHOICE CLICKED");
        HideChoices();
        GameManager.Instance.GetDialogueEvents().ChoiceSelected(choiceIndex);
        Debug.Log("Clicked !");
    }

    protected void HideChoices()
    {
        if (choicesTransform != null)
        {
            Debug.Log("Hide CHOICES");
            foreach (Transform btn in choicesTransform)
            {
                Destroy(btn.gameObject);
            }
            choicesTransform.gameObject.SetActive(false);
        }
    }

    protected override void ClearDialogue()
    {
        base.ClearDialogueTxt();
        HideChoices();
    }
}