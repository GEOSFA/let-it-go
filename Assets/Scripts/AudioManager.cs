using UnityEngine;
public class AudioManager : MonoBehaviour
{
    public static AudioManager Instance;
    [SerializeField] private AudioSource source;
    [SerializeField] private AudioClip introSound;
    [SerializeField] private AudioClip mainGameplaySound;
    [SerializeField] private AudioClip cutsceneSound;
    [SerializeField] private AudioClip growthSound;
    [SerializeField] private AudioClip dialogueSound;

    // ----------------------------- GETTERS / SETTERS ---------------------------------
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

    public AudioClip GetIntroSound()
    {
        return introSound;
    }
    public AudioClip GetMainGameplaySound()
    {
        return mainGameplaySound;
    }
    public AudioClip GetCutsceneSound()
    {
        return cutsceneSound;
    }
    public AudioClip GetGrowthSound()
    {
        return growthSound;
    }

    public AudioClip GetDialogueSound()
    {
        return dialogueSound;
    }

    public void PlayMusic(AudioClip newClip)
    {
        if (source.clip == newClip)
        {
            return;
        }
        source.clip = newClip;
        source.Play();
    }

    public void PlayDialogueSound()
    {
        source.PlayOneShot(dialogueSound, 0.5f);
    }
}