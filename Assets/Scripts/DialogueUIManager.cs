using Ink.Runtime;
using TMPro;
using UnityEngine;
using UnityEngine.UI;
using System.Collections;
using System.Collections.Generic;

public abstract class DialogueUIManager : MonoBehaviour
{
    [SerializeField] protected DialogueType dialogueType = DialogueType.Background;
    [SerializeField] protected TextMeshProUGUI dialogueTxt;
    [SerializeField] protected Transform dialogueBg;


    protected abstract void BuildDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder);
    protected abstract void UpdateDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder);
    protected abstract void ClearDialogue();

    public void BuildOrUpdate(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        if (transform.gameObject.activeInHierarchy) // if active on scene
        {
            Debug.Log("-------------- UI WAS UPDATED");
            UpdateDialogueUI(knotName, text, dialogueLabel, speaker, responder);
        }
        else
        {
            Debug.Log("-------------- UI WAS BUILT");
            BuildDialogueUI(knotName, text, dialogueLabel, speaker, responder);
        }
    }

    protected void HideDialogueUI()
    {
        gameObject.SetActive(false);
    }

    protected void ClearDialogueTxt()
    {
        dialogueTxt.text = "";
    }
}
