using System.Collections.Generic;
using UnityEngine;

public class GameManager : MonoBehaviour
{
    public static GameManager Instance; // singleton design pattern: one instance + global access point to it
    [SerializeField] private string introDialogueKnotName; // init knot name in ink story, where the story starts
    private DialogueEvents dialogueEvents = new DialogueEvents(); // handles any events regarding the dialogues
    private Dictionary<LifeFactor, bool> factorsActive = new Dictionary<LifeFactor, bool>();
    private float currentTimelinePoint = 0;
    //------------------------------ GETTERS / SETTERS ------------------------------
    public DialogueEvents GetDialogueEvents()
    {
        return dialogueEvents;
    }

    public Dictionary<LifeFactor, bool> GetFactorsActive()
    {
        return factorsActive;
    }

    public int GetCountFactorsActive()
    {
        return factorsActive.Count;
    }

    public float GetCurrentTimelinePoint()
    {
        return currentTimelinePoint;
    }

    public void SetCurrentTimelinePoint(float newValue)
    {
        currentTimelinePoint = newValue;
    }

    void Awake()
    {
        // Make sure there is only one instance of GameManager
        if (Instance == null) Instance = this;
        else Destroy(gameObject);

        DontDestroyOnLoad(gameObject);
    }

    void OnDestroy()
    {
        if (Instance == this)
        {
            Instance = null;
        }
    }

    // Start is called once before the first execution of Update after the MonoBehaviour is created
    void Start()
    {
        if (!introDialogueKnotName.Equals("")) // check if knot name provided on Inspector, if not trigger an enter event
        {
            dialogueEvents.EnterDialogue(introDialogueKnotName);
        }
    }

    // Update is called once per frame
    void Update()
    {

    }
}
