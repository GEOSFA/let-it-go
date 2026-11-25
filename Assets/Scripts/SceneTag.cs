using UnityEngine.SceneManagement;
public class SceneTag : Tag
{
    public SceneTag(string action, string where)
    {
        base.action = action;
        base.where = where;
    }

    public override void TakeAction()
    {
        if (base.action == "LOAD")
        {
            SceneManager.sceneLoaded += OnSceneLoaded;
            SceneManager.LoadSceneAsync(base.where);
        }
        else if (base.action == "UNLOAD")
        {

        }
    }

    private void OnSceneLoaded(Scene scene, LoadSceneMode mode)
    {
        SceneManager.sceneLoaded -= OnSceneLoaded;
        GameManager.Instance.GetDialogueEvents().Continue();
    }
}