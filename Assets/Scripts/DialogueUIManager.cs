using Ink.Runtime;
using TMPro;
using UnityEngine;
using UnityEngine.UI;
using System.Collections;
using System.Collections.Generic;

public class DialogueUIManager : MonoBehaviour
{
    [SerializeField] private DialogueType dialogueType = DialogueType.Background;
    [SerializeField] private TextMeshProUGUI dialogueTxt;
    [SerializeField] private Transform dialogueBg;
    [SerializeField] private Transform choicesTransform;
    [SerializeField] private GameObject choiceBtnPrefab;
    [SerializeField] private Transform leftSprite;
    [SerializeField] private Transform rightSprite;
    [SerializeField] private Transform emoteIconLeft;
    [SerializeField] private Transform emoteIconRight;
    [SerializeField] private Transform continueBtnIndication;
    [SerializeField] private DialogueManager dialogueManager;


    void Start()
    {
        GameManager.Instance.GetDialogueEvents().onEnterChoiceSpace += BuildChoices;
    }

    public void BuildOrUpdate(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        if (transform.gameObject.activeSelf) // if active on scene
        {
            UpdateDialogueUI(knotName, text, dialogueLabel, speaker, responder);
        }
        else
        {
            BuildDialogueUI(knotName, text, dialogueLabel, speaker, responder);
        }
    }

    private void BuildDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        dialogueBg.gameObject.SetActive(true);
        dialogueTxt.gameObject.SetActive(true);
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        if (knotName != "disclaimer")
        {
            dialogueTxt.text = isSpeaker ? speaker + ": \n" + text : responder + ": \n" + text;
        }
        else
        {
            dialogueTxt.text = text;
        }
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }

        if (dialogueType == DialogueType.Background) // has only text and choices: Intro scene
        {
            if (knotName != "disclaimer")
            {
                dialogueTxt.text = isSpeaker ? speaker + ": " + text : responder + ": " + text;
            }
            else
            {
                dialogueTxt.text = text;
            }
            if (choicesTransform != null) choicesTransform.gameObject.SetActive(true);
        }
        else if (dialogueType == DialogueType.Cutscene) // has only text: Cutscenes + Intro: Horizontal UI: and left / right sprite to speaker / responder
        {
            if (isSpeaker)
            {
                rightSprite.gameObject.SetActive(false);
                leftSprite.gameObject.SetActive(true);
            }
            else
            {
                leftSprite.gameObject.SetActive(false);
                rightSprite.gameObject.SetActive(true);
            }

        }
        else if (dialogueType == DialogueType.Main) // has text and choices: Main Gameplay: Vertical UI
        {

        }
    }

    private void UpdateDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        if (dialogueType == DialogueType.Background || dialogueType == DialogueType.Cutscene)
        {
            if (knotName != "disclaimer")
            {
                dialogueTxt.text = isSpeaker ? speaker + ": " + text : responder + ": " + text;
            }
            else // Disclaimer | No speaker
            {
                dialogueTxt.text = text;
            }
        }
        else if (dialogueType == DialogueType.Main)
        {
            dialogueTxt.text += "\n\n" + responder + ": " + text;
        }
        if (dialogueType == DialogueType.Cutscene)
        {
            if (isSpeaker)
            {
                rightSprite.gameObject.SetActive(false);
                leftSprite.gameObject.SetActive(true);
            }
            else
            {
                leftSprite.gameObject.SetActive(false);
                rightSprite.gameObject.SetActive(true);
            }
        }
    }

    private void BuildChoices(List<Choice> choices)
    {
        if (continueBtnIndication != null)
        {
            continueBtnIndication.gameObject.SetActive(false);
        }
        if ((dialogueType == DialogueType.Background || dialogueType == DialogueType.Main) && choicesTransform != null)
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

        // Cuscene Type doesn't have choices
    }

    private void OnChoiceSelected(int choiceIndex, string choiceTxt)
    {
        if (dialogueType == DialogueType.Main)
        {
            dialogueTxt.text += "\n" + "Self: " + choiceTxt;
        }

        HideChoices();
        GameManager.Instance.GetDialogueEvents().ChoiceSelected(choiceIndex);
        Debug.Log("Clicked !");
    }

    private void HideChoices()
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

    public void HideDialogueUI()
    {
        if (dialogueType == DialogueType.Background) // has only text and choices: Intro scene
        {

        }
        else if (dialogueType == DialogueType.Cutscene) // has only text: Cutscenes + Intro: Horizontal UI: and left / right sprite to speaker / responder
        {

        }
        else if (dialogueType == DialogueType.Main) // has text and choices: Main Gameplay: Vertical UI
        {

        }
    }

}
