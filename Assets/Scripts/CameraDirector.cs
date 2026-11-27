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
    public static CameraDirector Instance;
    [SerializeField] private List<CameraPoint> cameras;
    // A dictionary seems to not be able to get exposed on the Inspector so we use a List and then create 
    // a dictionary to have direct access in the value we seek every time
    private Dictionary<CameraPointType, Transform> cameraPointValues = new Dictionary<CameraPointType, Transform>();
    private float movementForce = 3f;
    private Transform currentTarget;
    private bool moving = false;
    private Camera mainCamera;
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
        mainCamera = Camera.main;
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

    void Update()
    {
        if (moving && currentTarget != null)
        {
            mainCamera.gameObject.transform.position = Vector3.Lerp(mainCamera.gameObject.transform.position, currentTarget.position, Time.deltaTime * movementForce);

            // check if camera reached its position
            if (Vector3.Distance(mainCamera.gameObject.transform.position, currentTarget.position) <= 0)
            {
                mainCamera.gameObject.transform.position = currentTarget.position;
                moving = false;
            }
        }
    }

    public void MoveCameraToPoint(Transform cameraTarget)
    {
        currentTarget = cameraTarget;
        moving = true;
    }
}
