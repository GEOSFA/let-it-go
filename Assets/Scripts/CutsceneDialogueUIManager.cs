using UnityEngine;


public class CutsceneDialogueUIManager : DialogueUIManager
{
    [SerializeField] private Transform leftSprite;
    [SerializeField] private Transform rightSprite;
    [SerializeField] private Transform emoteIconLeft;
    [SerializeField] private Transform emoteIconRight;
    [SerializeField] private Transform continueBtnIndication;

    protected override void BuildDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        dialogueBg.gameObject.SetActive(true);
        dialogueTxt.gameObject.SetActive(true);
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        dialogueTxt.text = isSpeaker ? speaker + ": " + text : responder + ": " + text;
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }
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

    protected override void UpdateDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        dialogueTxt.text = isSpeaker ? speaker + ": " + text : responder + ": " + text;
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

    protected override void ClearDialogue()
    {
        base.ClearDialogueTxt();
        continueBtnIndication.gameObject.SetActive(false);
    }
}