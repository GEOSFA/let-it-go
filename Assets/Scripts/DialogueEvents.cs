using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using System;
using Ink.Runtime;

public class DialogueEvents
{
    public event Action<string> onEnterDialogue;
    public event Action<string, string, DialogueLabel, string, string, string, string> onDialogueText;
    public event Action<List<Choice>> onEnterChoiceSpace;
    public event Action<int> onChoiceSelected;
    public event Action onContinue;
    public event Action<string> onWheelSpinned;

    public void EnterDialogue(string knotName)
    {
        onEnterDialogue?.Invoke(knotName);
    }

    public void DialogueChoices(List<Choice> currentChoices)
    {
        onEnterChoiceSpace?.Invoke(currentChoices);
    }

    public void DialogueTxt(string knotName, string dialogueLine, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder = "", string cutSpeaker = "")
    {
        onDialogueText?.Invoke(knotName, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
    }

    public void Continue()
    {
        onContinue?.Invoke();
    }

    public void ChoiceSelected(int choiceIndex)
    {
        onChoiceSelected?.Invoke(choiceIndex);
    }

    public void WheelSpinnedChoice(string wheelChoice)
    {
        onWheelSpinned?.Invoke(wheelChoice);
    }
}
