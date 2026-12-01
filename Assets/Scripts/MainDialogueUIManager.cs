public class MainDialogueUIManager : ChoiceDialogueUIManager
{

    protected override void BuildDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder = "", string cutSpeaker = "")
    {
        dialogueBg.gameObject.SetActive(true);
        dialogueTxt.gameObject.SetActive(true);
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        dialogueTxt.text = isSpeaker ? speaker + ": " + text : responder + ": " + text;
    }

    protected override void UpdateDialogueUI(string knotName, string text, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder = "", string cutSpeaker = "")
    {
        dialogueTxt.text += "\n\n" + responder + ": " + text;
    }

    protected override void OnChoiceSelected(int choiceIndex, string choiceTxt)
    {
        AudioManager.Instance.PlayDialogueSound();
        dialogueTxt.text += "\n" + "Self: " + choiceTxt;
        base.OnChoiceSelected(choiceIndex, choiceTxt);
    }
}