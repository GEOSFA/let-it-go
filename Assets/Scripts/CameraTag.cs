using UnityEngine;
public class CameraTag : Tag
{
    public CameraTag(string action, string where)
    {
        base.action = action;
        base.where = where;
    }

    public override void TakeAction()
    {
        if (base.where == "Player Init")
        {
            // position Scene's Main Camera to the Player's spot
            // set values
        }
        else if (base.where == "Career Init")
        {
            // position Scene's Main Camera to the Uncle Larry's spot
            // set values
        }
        else if (base.where == "Family Init")
        {
            // position Scene's Main Camera to the Uncle Larry's family spot
            // set values
        }
        else if (base.where == "Education Init")
        {
            // position Scene's Main Camera to the top of the class guy's spot
            // set values
        }
        else if (base.where == "Love Init")
        {
            // position Scene's Main Camera to the Pink Persona's spot
            // set values
        }
        else if (base.where == "Friendship Init")
        {
            // position Scene's Main Camera to the Nancy's spot
            // set values
        }
        else if (base.where == "Cutscene Init")
        {
            // position Scene's Main Camera to the Nancy's spot
            // set values
        }
        // Lerp to that position
        OnCameraInPlace();
    }

    private void OnCameraInPlace()
    {
        GameManager.Instance.GetDialogueEvents().Continue();
    }
}