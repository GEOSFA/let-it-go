using Ink.Runtime;
using UnityEngine;
using System.Collections.Generic;

public class BgDialogueUIManager : ChoiceDialogueUIManager
{
    [SerializeField] private Transform continueBtnIndication;
    [SerializeField] private Transform cutsceneContinueBtn;

    protected override void BuildDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder = "", string cutSpeaker = "")
    {
        dialogueBg.gameObject.SetActive(true);
        dialogueTxt.gameObject.SetActive(true);
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }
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

    protected override void UpdateDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder = "", string cutSpeaker = "")
    {
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        if (knotName != "disclaimer")
        {
            dialogueTxt.text = isSpeaker ? speaker + ": " + text : responder + ": " + text;
        }
        else // Disclaimer | No speaker
        {
            dialogueTxt.text = text;
        }
    }

    protected override void BuildChoices(List<Choice> choices)
    {
        continueBtnIndication.gameObject.SetActive(false);
        base.BuildChoices(choices);
        cutsceneContinueBtn.gameObject.SetActive(false);
    }
}