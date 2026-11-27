using TMPro;
using UnityEngine;
public abstract class DialogueUIManager : MonoBehaviour
{
    [SerializeField] protected DialogueType dialogueType = DialogueType.Background;
    [SerializeField] protected TextMeshProUGUI dialogueTxt;
    [SerializeField] protected Transform dialogueBg;


    protected abstract void BuildDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder, string cutSpeaker);
    protected abstract void UpdateDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder, string cutSpeaker);
    protected abstract void ClearDialogue();

    public void BuildOrUpdate(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder, string cutSpeaker)
    {
        if (transform.gameObject.activeInHierarchy) // if active on scene
        {
            Debug.Log("-------------- UI WAS UPDATED");
            UpdateDialogueUI(knotName, text, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
        }
        else
        {
            Debug.Log("-------------- UI WAS BUILT");
            BuildDialogueUI(knotName, text, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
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
