using UnityEngine;
using Ink.Runtime;


public class DialogueManager : MonoBehaviour
{
    public static DialogueManager Instance;
    [Header("Ink Story")]
    [SerializeField] private TextAsset inkJson;
    private Story story;
    private string currentknotName;
    private string dialogueLine;
    private DialogueLabel dialogueLabel;
    private string speaker;
    private string responder;

    void OnDisable()
    {
        GameManager.Instance.GetDialogueEvents().onEnterDialogue -= EnterDialogue;
        GameManager.Instance.GetDialogueEvents().onContinue -= ContinueOrExitStory;
        GameManager.Instance.GetDialogueEvents().onChoiceSelected -= ChoiceSelected;
        GameManager.Instance.GetDialogueEvents().onWheelSpinned -= WheelChoice;
    }

    void Awake()
    {
        // Make sure there is only one instance of GameManager
        if (Instance == null) Instance = this;
        else Destroy(gameObject);
        story = new Story(inkJson.text);
        DontDestroyOnLoad(gameObject);
    }

    void Start()
    {
        // subscribe to the event: listen this events
        GameManager.Instance.GetDialogueEvents().onEnterDialogue += EnterDialogue;
        GameManager.Instance.GetDialogueEvents().onContinue += ContinueOrExitStory;
        GameManager.Instance.GetDialogueEvents().onChoiceSelected += ChoiceSelected;
        GameManager.Instance.GetDialogueEvents().onWheelSpinned += WheelChoice;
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
            // Read next line
            dialogueLine = story.Continue();
            // read the following variables from ink: dialogueLabel, speaker, responder
            dialogueLabel = (string)story.variablesState["dialogueLabel"] == "speaker" ? DialogueLabel.Speaker : DialogueLabel.Responder;
            speaker = (string)story.variablesState["speaker"];
            responder = (string)story.variablesState["responder"];
            currentknotName = (string)story.variablesState["currentKnot"];
            Debug.Log("in Knot: " + currentknotName);
            // check for tags: they might trigger other events accordingly
            // story.currentTags: holds the tags for the single most recent line
            // do the stuff the tags say
            foreach (string tag in story.currentTags)
            {
                HandleTag(tag, dialogueLine, dialogueLabel, speaker, responder);
            }
            // lines that only contain tags / guides for Unity: return empty of whitespace string "" or \n
            // UI shouldn't be presented then or updated
            if (!string.IsNullOrWhiteSpace(dialogueLine))
            {
                // update text on UI
                GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder);
            }
            Debug.Log(dialogueLine);
            // continue the story
        }
        Debug.Log("BEFORE ExitDialogueOrChoice()");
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
        Debug.Log("CHOICE MADE: " + index);
        ContinueOrExitStory();
    }

    private void HandleTag(string tag, string dialogueLine, DialogueLabel dialogueLabel, string speaker, string responder)
    {
        Debug.Log("TAG: " + tag + ", total tags: " + story.currentTags.Count);
        string[] code = tag.Split(": ");
        if (code[0] == TagType.SCENE.ToString())
        {
            SceneTag sceneTag = new SceneTag(code[1], code[2]);
            sceneTag.TakeAction();
        }
        else if (code[0] == TagType.UI.ToString())
        {
            // inform UI: update UI or if not already active, activate it
            GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder);
        }
        else if (code[0] == TagType.CAMERA.ToString())
        {
            CameraTag cameraTag = new CameraTag(code[1], code[2]);
            cameraTag.TakeAction();
        }
    }

    private void WheelChoice(string choice)
    {
        // set ink variable with ink choice

        // Continue
        ContinueOrExitStory();
    }
}
