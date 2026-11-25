using UnityEngine;
public class CameraTag : Tag
{
    private CameraDirector cameraDirector;
    public CameraTag(string action, string where)
    {
        base.action = action;
        base.where = where;
        cameraDirector = Camera.main.gameObject.GetComponent<CameraDirector>();
    }

    public override void TakeAction()
    {
        Transform cameraTarget = Camera.main.transform;
        if (base.where == "Player Init")
        {
            // position Scene's Main Camera to the Player's spot
            // set values
            cameraDirector.GetCameraPonits().TryGetValue(CameraPointType.Player, out cameraTarget);
        }
        else if (base.where == "Career Init")
        {
            // position Scene's Main Camera to the Uncle Larry's spot
            // set values
            cameraDirector.GetCameraPonits().TryGetValue(CameraPointType.Career, out cameraTarget);
        }
        else if (base.where == "Family Init")
        {
            // position Scene's Main Camera to the Uncle Larry's family spot
            // set values
            cameraDirector.GetCameraPonits().TryGetValue(CameraPointType.Family, out cameraTarget);
        }
        else if (base.where == "Education Init")
        {
            // position Scene's Main Camera to the top of the class guy's spot
            // set values
            cameraDirector.GetCameraPonits().TryGetValue(CameraPointType.Education, out cameraTarget);
        }
        else if (base.where == "Love Init")
        {
            // position Scene's Main Camera to the Pink Persona's spot
            // set values
            cameraDirector.GetCameraPonits().TryGetValue(CameraPointType.Love, out cameraTarget);
        }
        else if (base.where == "Friendship Init")
        {
            // position Scene's Main Camera to the Nancy's spot
            // set values
            cameraDirector.GetCameraPonits().TryGetValue(CameraPointType.Friendship, out cameraTarget);
        }
        else if (base.where == "Cutscene Init")
        {
            // position Scene's Main Camera to the Nancy's spot
            // set values
            cameraDirector.GetCameraPonits().TryGetValue(CameraPointType.Cutscene, out cameraTarget);
        }
        // Lerp to that position
        cameraDirector.MoveCameraToPoint(cameraTarget);
    }
}