using System;
using System.Collections;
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
    public static CameraDirector Instance;
    [SerializeField] private List<CameraPoint> cameras;
    // A dictionary seems to not be able to get exposed on the Inspector so we use a List and then create 
    // a dictionary to have direct access in the value we seek every time
    private Dictionary<CameraPointType, Transform> cameraPointValues = new Dictionary<CameraPointType, Transform>();
    private float movementForce = 3f;
    private Camera childCamera;
    private Transform currentTarget;
    [SerializeField] private float waitForCameraInPlace = 1f;
    // ----------------------------- GETTERS / SETTERS -----------------------------------
    public Dictionary<CameraPointType, Transform> GetCameraPonits()
    {
        return cameraPointValues;
    }

    void Awake()
    {
        // Make sure there is only one instance of GameManager
        if (Instance == null)
        {
            Instance = this;
        }
        else Destroy(gameObject);
        childCamera = GetComponentInChildren<Camera>();
        foreach (CameraPoint point in cameras)
        {
            cameraPointValues.Add(point.type, point.value);
        }

        DontDestroyOnLoad(gameObject);
    }
    void OnDestroy()
    {
        if (Instance == this)
        {
            Instance = null;
        }
    }


    public void MoveCameraToPoint(Transform cameraTarget)
    {
        currentTarget = cameraTarget;

        StartCoroutine(MoveRoutine());
    }

    private IEnumerator MoveRoutine()
    {
        // check if camera reached its position
        while (Vector3.Distance(childCamera.gameObject.transform.position, currentTarget.position) > 0.05f)
        {
            childCamera.gameObject.transform.position = Vector3.Lerp(childCamera.gameObject.transform.position, currentTarget.position, Time.deltaTime * movementForce);
            yield return null;
        }

        childCamera.gameObject.transform.position = currentTarget.position;

        // wait for camera to move to its point
        yield return new WaitForSeconds(waitForCameraInPlace);

        DialogueManager.Instance.AfterCameraInPlace();
    }
}
