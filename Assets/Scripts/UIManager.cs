using Unity.VisualScripting;
using UnityEngine;
using UnityEngine.InputSystem;

public class UIManager : MonoBehaviour
{
    public static UIManager Instance;
    [SerializeField] private DialogueUIManager backgroundDialogue;
    [SerializeField] private DialogueUIManager mainDialogue;
    [SerializeField] private DialogueUIManager cutsceneDialogue;
    [SerializeField] private WheelOfLifeUI wheelOfLifeUI;
    [SerializeField] private TimelineUI timeline;
    private Transform continueBtnIndicationBg;
    private Transform continueBtnIndicationCut;
    private InputAction continueAction;

    void OnDestroy()
    {
        if (Instance == this)
        {
            Instance = null;
            GameManager.Instance.GetDialogueEvents().onDialogueText -= ActivateDialogue;
        }
    }

    void OnDisable()
    {
        GameManager.Instance.GetDialogueEvents().onDialogueText -= ActivateDialogue;
    }

    void Awake()
    {
        // Make sure there is only one instance of GameManager
        if (Instance == null) Instance = this;
        else Destroy(gameObject);
        DontDestroyOnLoad(gameObject);
    }
    void Start()
    {
        GameManager.Instance.GetDialogueEvents().onDialogueText += ActivateDialogue;
        continueAction = InputSystem.actions.FindAction("UI/Continue");
        continueAction.Enable();
        continueBtnIndicationBg = backgroundDialogue.transform.Find("Continue");
        continueBtnIndicationCut = cutsceneDialogue.transform.Find("Continue");
    }


    void Update()
    {

        if (continueAction.WasPressedThisFrame())
        {
            AudioManager.Instance.PlayDialogueSound();
            if (continueBtnIndicationBg != null && continueBtnIndicationBg.gameObject.activeInHierarchy)
            {
                GameManager.Instance.GetDialogueEvents().Continue();
            }
            else if (continueBtnIndicationCut != null && continueBtnIndicationCut.gameObject.activeInHierarchy)
            {
                GameManager.Instance.GetDialogueEvents().Continue();
            }
        }
    }


    private void ActivateDialogue(string knotName, string dialogueLine, DialogueLabel dialogueLabel, string speaker, string responder, string cutResponder = "", string cutSpeaker = "")
    {
        if (knotName == "introUnknownVoice")
        {
            continueBtnIndicationBg.gameObject.SetActive(false);
            ActivateCutsceneDialogue(true, knotName, dialogueLine, dialogueLabel, speaker, responder);
        }
        else if (knotName == "disclaimer" || knotName == "introSelf" || knotName == "mainScene")
        {
            ActivateCutsceneDialogue(false);
            ActivateBackgroundDialogue(true, knotName, dialogueLine, dialogueLabel, speaker, responder);
            AudioManager.Instance.PlayMusic(AudioManager.Instance.GetIntroSound());
        }
        else if (knotName == "wheelOfLife")
        {
            ActivateBackgroundDialogue(false);
            ActivateCutsceneDialogue(false);
            ActivateMainDialogue(false);
            timeline.gameObject.SetActive(true);
            ActivateWheelOfLife(true);
            AudioManager.Instance.PlayMusic(AudioManager.Instance.GetMainGameplaySound());
        }
        else if (knotName == "gameStagnant")
        {
            ActivateCutsceneDialogue(false);
            ActivateMainDialogue(false);
            timeline.gameObject.SetActive(false);
            ActivateWheelOfLife(false);
            ActivateBackgroundDialogue(true, knotName, dialogueLine, dialogueLabel, speaker, responder);
        }
        else if (knotName == "gameGrowth")
        {
            ActivateCutsceneDialogue(false);
            ActivateMainDialogue(false);
            timeline.gameObject.SetActive(false);
            ActivateWheelOfLife(false);
            ActivateBackgroundDialogue(false);
            AudioManager.Instance.PlayMusic(AudioManager.Instance.GetGrowthSound());
        }
        else if (knotName.Contains("Visit") || knotName == "careerCutscenes" || knotName == "familyCutscenes" || knotName == "educationCutscenes" || knotName == "loveCutscenes" || knotName == "friendshipCutscenes")
        {
            ActivateBackgroundDialogue(false);
            ActivateMainDialogue(false);
            timeline.gameObject.SetActive(false);
            ActivateWheelOfLife(false);
            ActivateCutsceneDialogue(true, knotName, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
            AudioManager.Instance.PlayMusic(AudioManager.Instance.GetCutsceneSound());
        }
        else if (knotName == "cutscenes")
        {
            ActivateBackgroundDialogue(false);
            ActivateMainDialogue(false);
            ActivateWheelOfLife(false);
            ActivateCutsceneDialogue(false);
            timeline.gameObject.SetActive(true);
        }
        else
        {
            ActivateBackgroundDialogue(false);
            ActivateCutsceneDialogue(false);
            ActivateWheelOfLife(false);
            ActivateMainDialogue(true, knotName, dialogueLine, dialogueLabel, speaker, responder);
        }
    }

    public void ActivateBackgroundDialogue(bool activate, string knotName = "", string dialogueLine = "", DialogueLabel dialogueLabel = DialogueLabel.Speaker, string speaker = "", string responder = "")
    {
        if (activate) backgroundDialogue.BuildOrUpdate(knotName, dialogueLine, dialogueLabel, speaker, responder, "", "");
        backgroundDialogue.gameObject.SetActive(activate);
    }

    public void ActivateMainDialogue(bool activate, string knotName = "", string dialogueLine = "", DialogueLabel dialogueLabel = DialogueLabel.Speaker, string speaker = "", string responder = "")
    {
        if (activate) mainDialogue.BuildOrUpdate(knotName, dialogueLine, dialogueLabel, speaker, responder, "", "");
        mainDialogue.gameObject.SetActive(activate);
    }

    public void ActivateCutsceneDialogue(bool activate, string knotName = "", string dialogueLine = "", DialogueLabel dialogueLabel = DialogueLabel.Speaker, string speaker = "", string responder = "", string cutResponder = "", string cutSpeaker = "")
    {
        if (activate) cutsceneDialogue.BuildOrUpdate(knotName, dialogueLine, dialogueLabel, speaker, responder, cutResponder, cutSpeaker);
        cutsceneDialogue.gameObject.SetActive(activate);
    }

    public void ActivateWheelOfLife(bool activate)
    {
        if (activate) wheelOfLifeUI.BuildUI();
        wheelOfLifeUI.gameObject.SetActive(activate);
    }

    public void MovePlayerToPoint(float currentTimelinePoint)
    {
        StartCoroutine(timeline.PlayerToPoint(currentTimelinePoint));
    }
}
