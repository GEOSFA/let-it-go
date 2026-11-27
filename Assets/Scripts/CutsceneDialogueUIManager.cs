using UnityEngine;


public class CutsceneDialogueUIManager : DialogueUIManager
{
    [SerializeField] private Transform leftSprite;
    [SerializeField] private Transform rightSprite;
    [SerializeField] private Transform emoteIconLeft;
    [SerializeField] private Transform emoteIconRight;
    [SerializeField] private Transform continueBtnIndication;

    protected override void BuildDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder, string cutSpeaker)
    {
        dialogueBg.gameObject.SetActive(true);
        dialogueTxt.gameObject.SetActive(true);
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        bool isResponder = dialogueLabel == DialogueLabel.Responder;
        bool isCutSpeaker = dialogueLabel == DialogueLabel.CutSpeaker;
        bool isCutResponder = dialogueLabel == DialogueLabel.CutResponder;
        dialogueTxt.text = isSpeaker ? speaker + ": " + text :
           isResponder ? responder + ": " + text :
           isCutResponder ? cutResponder + ": " + text : cutSpeaker + ": " + text;
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }
        if (isSpeaker || isCutSpeaker)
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

    protected override void UpdateDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder, string cutSpeaker)
    {
        if (continueBtnIndication != null)
        { continueBtnIndication.gameObject.SetActive(true); }
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        bool isResponder = dialogueLabel == DialogueLabel.Responder;
        bool isCutSpeaker = dialogueLabel == DialogueLabel.CutSpeaker;
        bool isCutResponder = dialogueLabel == DialogueLabel.CutResponder;
        dialogueTxt.text = isSpeaker ? speaker + ": " + text :
           isResponder ? responder + ": " + text :
           isCutResponder ? cutResponder + ": " + text : cutSpeaker + ": " + text;
        if (isSpeaker || isCutSpeaker)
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