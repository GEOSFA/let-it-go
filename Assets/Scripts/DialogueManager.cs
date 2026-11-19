using UnityEngine;
using Ink.Runtime;

public class DialogueManager : MonoBehaviour
{
    [Header("Ink Story")]
    [SerializeField] private TextAsset inkJson;
    private Story story;

    void Awake()
    {
        story = new Story(inkJson.text);
    }

    void Start()
    {
        // subscribe to the event: listen this events
        GameManager.Instance.GetDialogueEvents().onEnterDialogue += EnterDialogue;
    }

    private void EnterDialogue(string knotName)
    {
        if (!knotName.Equals(""))
        {
            // jump to knot with name = knotName
            story.ChoosePathString(knotName);
            Debug.Log("DialogueManager: EnterDialogue(): Entering Knot: " + knotName);
        }
        else
        {
            Debug.Log("DialogueManager: EnterDialogue(): knot name was empty: " + knotName);
        }

        // kick off story
        ContinueOrExitStory();
    }

    private void ContinueOrExitStory()
    {
        while (story.canContinue) // if we can access next line of dialogue
        // canContinue = true: another line of text, a divert, or a tag
        // canContinue = false: choices or end
        {
            string dialogueLine = story.Continue();
            // lines that only contain tags / guides for Unity: return empty of whitespace string "" or \n
            // UI shouldn't be presented then or updated
            if (!string.IsNullOrWhiteSpace(dialogueLine))
            {
                // inform the GameManager to inform UI: update UI or if not already active, activate it
            }
            Debug.Log(dialogueLine);

            // check for tags: they might trigger other events accordingly
            // story.currentTags: holds the tags for the single most recent line
            // do the stuff the tags say


            // continue the story
        }
        ExitDialogueOrChoice();
    }

    private void ExitDialogueOrChoice()
    {
        // choices
        if (story.currentChoices.Count > 0)
        {
            // inform GameManager to inform UI: enable choice UI
            Debug.Log("Choices: " + story.currentChoices.Count);
            // re-enter dialogue the dialogue event
            ContinueOrExitStory();
        }
        else
        {
            // exit 
            Debug.Log("Exiting Dialogue");
            // reset story state
            story.ResetState();
            GameManager.Instance.GetDialogueEvents().onEnterDialogue -= EnterDialogue;

            // inform GameManager to inform UI: disable dialogue UI
        }
    }
}
