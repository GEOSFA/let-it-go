using UnityEngine;
using Ink.Runtime;
using UnityEngine.SceneManagement;

public class DialogueManager : MonoBehaviour
{
    [Header("Ink Story")]
    [SerializeField] private TextAsset inkJson;
    private Story story;
    private string currentknotName;

    void OnDisable()
    {
        GameManager.Instance.GetDialogueEvents().onEnterDialogue -= EnterDialogue;
        GameManager.Instance.GetDialogueEvents().onContinue -= ContinueOrExitStory;
        GameManager.Instance.GetDialogueEvents().onChoiceSelected -= ChoiceSelected;
    }

    void Awake()
    {
        story = new Story(inkJson.text);
    }

    void Start()
    {
        // subscribe to the event: listen this events
        GameManager.Instance.GetDialogueEvents().onEnterDialogue += EnterDialogue;
        GameManager.Instance.GetDialogueEvents().onContinue += ContinueOrExitStory;
        GameManager.Instance.GetDialogueEvents().onChoiceSelected += ChoiceSelected;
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

    public void ContinueOrExitStory()
    {
        if (story.canContinue) // if we can access next line of dialogue
        // canContinue = true: another line of text, a divert, or a tag
        // canContinue = false: choices or end
        {
            string dialogueLine = story.Continue();
            // read the following variables from ink: dialogueLabel, speaker, responder
            DialogueLabel dialogueLabel = (string)story.variablesState["dialogueLabel"] == "speaker" ? DialogueLabel.Speaker : DialogueLabel.Responder;
            string speaker = (string)story.variablesState["speaker"];
            string responder = (string)story.variablesState["responder"];
            // lines that only contain tags / guides for Unity: return empty of whitespace string "" or \n
            // UI shouldn't be presented then or updated
            if (!string.IsNullOrWhiteSpace(dialogueLine))
            {
                string path = story.state.currentPathString;
                string knotName = !string.IsNullOrEmpty(path) ? path.Split('.')[0] : currentknotName;
                currentknotName = knotName;
                Debug.Log("in Knot: " + knotName);
                // inform UI: update UI or if not already active, activate it
                GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder);
            }
            Debug.Log(dialogueLine);

            // check for tags: they might trigger other events accordingly
            // story.currentTags: holds the tags for the single most recent line
            // do the stuff the tags say
            foreach (string tag in story.currentTags)
            {
                HandleTag(tag, dialogueLine, dialogueLabel, speaker, responder);
            }

            // continue the story
        }
        ExitDialogueOrChoice();
    }

    private void ExitDialogueOrChoice()
    {
        // choices
        if (story.currentChoices.Count > 0)
        {
            // inform UI: enable choice UI
            Debug.Log("Choices: " + story.currentChoices.Count);
            GameManager.Instance.GetDialogueEvents().DialogueChoices(story.currentChoices);
            // re-enter dialogue the dialogue event
            // ContinueOrExitStory();
        }
        else
        {
            // exit 
            Debug.Log("Exiting Line Dialogue");

            // inform GameManager to inform UI: disable dialogue UI
        }
    }

    private void ChoiceSelected(int index)
    {
        story.ChooseChoiceIndex(index);
        ContinueOrExitStory();
    }

    private void HandleTag(string tag, string dialogueLine, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        Debug.Log("TAG: " + tag);
        string[] code = tag.Split(": ");
        if (code[0] == "SCENE")
        {
            if (code[1] == "LOAD")
            {
                SceneManager.LoadScene(code[2]);
            }
            else if (code[1] == "UNLOAD")
            {

            }
        }
        else if (code[0] == "UI")
        {
            // inform UI: update UI or if not already active, activate it
            GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder);
        }
    }
}
