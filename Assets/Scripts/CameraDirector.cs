using System;
using System.Collections.Generic;
using NUnit.Framework;
using UnityEngine;

[Serializable]
public struct CameraPoint
{
    public CameraPointType type;
    public Transform value;
}

public class CameraDirector : MonoBehaviour
{
    [SerializeField] private List<CameraPoint> cameras;
    // A dictionary seems to not be able to get exposed on the Inspector so we use a List and then create 
    // a dictionary to have direct access in the value we seek every time
    private Dictionary<CameraPointType, Transform> cameraPointValues = new Dictionary<CameraPointType, Transform>();
    private float movementForce = 3f;
    private Transform currentTarget;
    private bool moving = false;
    // ----------------------------- GETTERS / SETTERS -----------------------------------
    public Dictionary<CameraPointType, Transform> GetCameraPonits()
    {
        return cameraPointValues;
    }

    void Awake()
    {
        foreach (CameraPoint point in cameras)
        {
            cameraPointValues.Add(point.type, point.value);
        }
    }

    void Update()
    {
        if (moving && currentTarget != null)
        {
            transform.position = Vector3.Lerp(transform.position, currentTarget.position, Time.deltaTime * movementForce);

            // check if camera reached its position
            if (Vector3.Distance(transform.position, currentTarget.position) <= 0)
            {
                transform.position = currentTarget.position;
                moving = false;
                OnCameraInPlace();
            }
        }
    }

    public void MoveCameraToPoint(Transform cameraTarget)
    {
        currentTarget = cameraTarget;
        moving = true;
    }

    private void OnCameraInPlace()
    {
        GameManager.Instance.GetDialogueEvents().Continue();
    }
}
