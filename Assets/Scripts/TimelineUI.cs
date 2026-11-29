
using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class TimelineUI : MonoBehaviour
{
    [SerializeField] private Transform self;
    [SerializeField] private Transform center;
    [SerializeField] private List<Transform> negativePoints;
    [SerializeField] private List<Transform> positivePoints;
    [SerializeField] private List<Transform> pastVisits;
    [SerializeField] private List<Transform> futureVisits;
    private float waitForPlayerInPoint = 1f;
    private float movementForce = 3f;

    public IEnumerator PlayerToPoint(float currentTimelinePoint)
    {
        // find which targetPosition references the currentTimelinePoint
        Transform targetPosition = FloatPointToTimelineObj(currentTimelinePoint);
        while (Vector3.Distance(self.GetComponent<RectTransform>().anchoredPosition, targetPosition.GetComponent<RectTransform>().anchoredPosition) > 0.05f)
        {
            self.GetComponent<RectTransform>().anchoredPosition = Vector3.Lerp(self.GetComponent<RectTransform>().anchoredPosition, targetPosition.GetComponent<RectTransform>().anchoredPosition, Time.deltaTime * movementForce);
            yield return null;
        }

        self.GetComponent<RectTransform>().anchoredPosition = targetPosition.GetComponent<RectTransform>().anchoredPosition;

        // wait for player to move to its point
        yield return new WaitForSeconds(waitForPlayerInPoint);

        if (currentTimelinePoint == 1)
        {
            Destroy(futureVisits[0].gameObject);
        }
        else if (currentTimelinePoint == 2)
        {
            Destroy(futureVisits[1].gameObject);
        }
        else if (currentTimelinePoint == -1)
        {
            Destroy(pastVisits[0].gameObject);
        }
        else if (currentTimelinePoint == -2)
        {
            Destroy(pastVisits[1].gameObject);
        }

        DialogueManager.Instance.AfterPlayerInPlaceTimeline();
    }
    private Transform FloatPointToTimelineObj(float pointValue)
    {
        if (pointValue > 0)
        {
            // search in positive points
            // each point is + 0.5 and player starts from zero, meaning 0.5, 1, 1.5, 2, ...
            // i in list -> number: 0 -> 0.5, 1 -> 1, 2 -> 1.5, 3 -> 2
            // i = 2 * number -1
            int i = Mathf.RoundToInt(2 * pointValue - 1);
            Debug.Log("i:     " + i);
            return positivePoints[i];
        }
        else if (pointValue < 0)
        {
            // search in negative points
            // each point is -0.5 and player starts from zero, meaning -0.5, -1, -1.5,2, ...
            // same as above but we don't need the negative indication, so we'll use absolute value
            int i = Mathf.RoundToInt(2 * Mathf.Abs(pointValue) - 1);
            Debug.Log("i:     " + i);
            return negativePoints[i];
        }
        else
        {
            return center;
        }
    }
}

