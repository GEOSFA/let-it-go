using UnityEngine;
using Ink.Runtime;
using System;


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
    private string cutSpeaker;
    private string cutResponder;
    private bool wheelValReady = false;
    private string wheelChoice = "";
    private string stateTag = "";
    private bool isFirstBuiltUI = true;
    private bool gameReset = false;
    private bool chainsHappended = false;
    void OnDisable()
    {
        GameManager.Instance.GetDialogueEvents().onEnterDialogue -= EnterDialogue;
        GameManager.Instance.GetDialogueEvents().onContinue -= ContinueOrExitStory;
        GameManager.Instance.GetDialogueEvents().onChoiceSelected -= ChoiceSelected;
        GameManager.Instance.GetDialogueEvents().onWheelSpinned -= WheelChoice;
    }

    void OnDestroy()
    {
        if (Instance == this)
        {
            Instance = null;
            GameManager.Instance.GetDialogueEvents().onEnterDialogue -= EnterDialogue;
            GameManager.Instance.GetDialogueEvents().onContinue -= ContinueOrExitStory;
            GameManager.Instance.GetDialogueEvents().onChoiceSelected -= ChoiceSelected;
            GameManager.Instance.GetDialogueEvents().onWheelSpinned -= WheelChoice;
        }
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
            currentknotName = (string)story.variablesState["currentKnot"];
            Debug.Log("in Knot: " + currentknotName);
            Debug.Log("NEW LINE: ........" + dialogueLine);
            // read the following variables from ink: dialogueLabel, speaker, responder
            dialogueLabel = (string)story.variablesState["dialogueLabel"] == "speaker" ? DialogueLabel.Speaker :
            (string)story.variablesState["dialogueLabel"] == "responder" ? DialogueLabel.Responder :
            (string)story.variablesState["dialogueLabel"] == "cutscene_responder" ? DialogueLabel.CutResponder : DialogueLabel.CutSpeaker;
            speaker = (string)story.variablesState["speaker"];
            responder = (string)story.variablesState["responder"];
            cutSpeaker = (string)story.variablesState["cutscene_speaker"];
            cutResponder = (string)story.variablesState["cutscene_responder"];

            // check for tags: they might trigger other events accordingly
            // story.currentTags: holds the tags for the single most recent line
            // do the stuff the tags say
            foreach (string tag in story.currentTags)
            {
                // State tag requires for the wheel to first has been spinned, but tags are handled
                // linear
                if (tag.Contains(TagType.STATE.ToString()) && tag.Contains(StateType.WHEEL.ToString()) && !wheelValReady)
                {
                    Debug.Log("Value not ready yet...");
                    stateTag = tag;
                    return;
                }
                HandleTag(tag, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
            }
            // lines that only contain tags / guides for Unity: return empty of whitespace string "" or \n
            // UI shouldn't be presented then or updated
            if (!string.IsNullOrWhiteSpace(dialogueLine) && !isFirstBuiltUI)
            {
                // update text on UI
                GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
                Debug.Log("~~~~~~~~~~~~~~ UPDATE BUILD");
            }
            Debug.Log(dialogueLine);
            // continue the story
        }
        Debug.Log("BEFORE ExitDialogueOrChoice()");
        ExitDialogueOrChoice();
    }

    private void ExitDialogueOrChoice()
    {
        isFirstBuiltUI = false;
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
            if (gameReset)
            {
                story.ResetState();
                GameReset.Instance.RestartGame();
            }

            if (currentknotName == "gameStagnant")
            {
                GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
                gameReset = true;
                return;
            }
            if (currentknotName == "gameGrowth")
            {
                GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
                gameReset = true;
                return;
            }
        }
    }

    private void ChoiceSelected(int index)
    {
        story.ChooseChoiceIndex(index);
        Debug.Log("CHOICE MADE: " + index);
        ContinueOrExitStory();
    }

    private void HandleTag(string tag, string dialogueLine, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder, string cutSpeaker)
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
            isFirstBuiltUI = true;
            float currentPoints = GameManager.Instance.GetCurrentTimelinePoint();
            GameManager.Instance.GetFactorsActive().Clear();
            // check factors status from ink: if deactivated we don't have to add them
            if ((bool)story.variablesState["loveActive"])
            {
                GameManager.Instance.GetFactorsActive().Add(LifeFactor.Love, true);
            }
            if ((bool)story.variablesState["familyActive"])
            {
                GameManager.Instance.GetFactorsActive().Add(LifeFactor.Family, true);
            }
            if ((bool)story.variablesState["educationActive"])
            {
                GameManager.Instance.GetFactorsActive().Add(LifeFactor.Education, true);
            }
            if ((bool)story.variablesState["careerActive"])
            {
                GameManager.Instance.GetFactorsActive().Add(LifeFactor.Career, true);
            }
            if ((bool)story.variablesState["friendshipActive"])
            {
                GameManager.Instance.GetFactorsActive().Add(LifeFactor.Friendship, true);
            }

            GameManager.Instance.GetDialogueEvents().DialogueTxt(currentknotName, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
            Debug.Log("~~~~~~~~~~~~~~ FIRST BUILD");
        }
        else if (code[0] == TagType.CAMERA.ToString())
        {
            CameraTag cameraTag = new CameraTag(code[1], code[2]);
            cameraTag.TakeAction();
        }
        else if (code[0] == TagType.STATE.ToString())
        {
            if (code[1] == StateType.WHEEL.ToString())
            {
                Debug.Log("STATE TAG: " + stateTag + " code[2]: " + code[2]);
                story.variablesState[code[2]] = wheelChoice;
                Debug.Log((string)story.variablesState[code[2]]);
                wheelValReady = false;
                wheelChoice = "";
            }
            else if (code[1] == StateType.TIMELINE.ToString())
            {
                float floatValue = Convert.ToSingle(story.variablesState[code[2]]);
                GameManager.Instance.SetCurrentTimelinePoint(floatValue);
                Debug.Log("STATE TAG: variable from ink value: " + floatValue);
                UIManager.Instance.MovePlayerToPoint(floatValue);
            }
        }
        else if (code[0] == TagType.ANIMATION.ToString())
        {
            Debug.Log("ANIMEATION TAG: code[2]: " + code[2]);
            AnimationTag animationTag = new AnimationTag(code[1], code[2]);
            animationTag.TakeAction();
        }
        else if (code[0] == TagType.ELEMENT.ToString())
        {
            if (code[1] == ElementType.CHARACTER.ToString())
            {
                Graphics2DManager.Instance.LoadCharacter(code[2], dialogueLabel);
            }
            if (code[1] == ElementType.EMOTE.ToString())
            {
                Debug.Log("++++++++++++++++++ emote");
                Graphics2DManager.Instance.LoadEmote(code[2], dialogueLabel);
            }
            if (code[1] == ElementType.ELEMENT.ToString())
            {
                Graphics2DManager.Instance.LoadElement(code[2], dialogueLabel);
            }
        }
        else if (code[0] == "GAME")
        {
            Graphics3DManager.Instance.BreakAllChains();
        }
    }

    private void WheelChoice(string choice)
    {
        // inform that value is ready
        wheelValReady = true;
        wheelChoice = choice;
        Debug.Log("Choice passed to Dialogue manager: " + wheelChoice + " value ready: " + wheelValReady);
        HandleTag(stateTag, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
        story.ChoosePathString("wheelOfLife.wheel_resolve");
        currentknotName = "wheelOfLife";
        // Continue
        ContinueOrExitStory();
    }

    public void AfterChains()
    {
        Debug.Log("+++++++++++ CHAINS BROKE ++++++++++++++");
        chainsHappended = true;
        ContinueOrExitStory();
    }

    public void AfterCameraInPlace()
    {
        Debug.Log("+++++++++++ CAMERA IN PLACE ++++++++++++++");
        ExitDialogueOrChoice();
    }

    public void AfterPlayerInPlaceTimeline()
    {
        Debug.Log("+++++++++++ PLAYER IN PLACE ++++++++++++++");
        if (!chainsHappended)
        {
            Debug.Log("+++++++++++ CONTINUE STORY ++++++++++++++");
            ContinueOrExitStory();
        }
        else
        {
            Debug.Log("+++++++++++ EXIT STORY ++++++++++++++");
            chainsHappended = false;
            ExitDialogueOrChoice();
        }

    }
}
