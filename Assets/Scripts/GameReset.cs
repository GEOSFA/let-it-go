
using UnityEngine;
using UnityEngine.SceneManagement;

public class GameReset : MonoBehaviour
{
    public static GameReset Instance;

    void Awake()
    {
        // Make sure there is only one instance of GameManager
        if (Instance == null) Instance = this;
        else Destroy(gameObject);

        DontDestroyOnLoad(gameObject);
    }
    public void RestartGame()
    {
        // destroy singleton classes
        if (DialogueManager.Instance != null) Destroy(DialogueManager.Instance.gameObject);
        if (AudioManager.Instance != null) Destroy(AudioManager.Instance.gameObject);
        if (UIManager.Instance != null) Destroy(UIManager.Instance.gameObject);
        if (CameraDirector.Instance != null) Destroy(CameraDirector.Instance.gameObject);
        if (Graphics3DManager.Instance != null) Destroy(Graphics3DManager.Instance.gameObject);
        if (Graphics2DManager.Instance != null) Destroy(Graphics2DManager.Instance.gameObject);
        if (GameManager.Instance != null) Destroy(GameManager.Instance.gameObject);

        SceneManager.LoadScene(0);
    }
}