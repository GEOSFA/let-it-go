using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class FactorChains : MonoBehaviour
{
    [SerializeField] private LifeFactor lifeFactor;
    [SerializeField] private Transform neckChain;
    [SerializeField] private Transform armChain;
    [SerializeField] private Transform angleChain;
    [SerializeField] private float waitAfterBreak = 1f;


    // -------------------- GETTERS / SETTERS -----------------------------------
    public LifeFactor GetLifeFactor()
    {
        return lifeFactor;
    }

    public void BreakChains(ChainType chain)
    {
        StartCoroutine(BreakChainsRoutine(chain));
    }

    public IEnumerator BreakChainsRoutine(ChainType chain)
    {
        if (chain == ChainType.All)
        {
            // break all chains
            if (neckChain != null) Destroy(neckChain.gameObject);
            if (armChain != null) Destroy(armChain.gameObject);
            if (angleChain != null) Destroy(angleChain.gameObject);
        }
        else if (chain == ChainType.Angle)
        {
            if (angleChain != null) Destroy(angleChain.gameObject);
        }
        else if (chain == ChainType.Arm)
        {
            if (armChain != null) Destroy(armChain.gameObject);
        }
        else if (chain == ChainType.Neck)
        {
            if (neckChain != null) Destroy(neckChain.gameObject);
        }
        else
        {
            Debug.Log("It's a NONE TYPE CHAIN");
        }

        // wait for the break animation to play out
        yield return new WaitForSeconds(waitAfterBreak);

        // Inform the dialogue Manager that it can continue
        DialogueManager.Instance.AfterChains();
    }

    public void BreakAllChains()
    {
        StartCoroutine(BreakAllChainsRoutine());
    }

    public IEnumerator BreakAllChainsRoutine()
    {
        // break all chains
        if (neckChain != null) Destroy(neckChain.gameObject);
        if (armChain != null) Destroy(armChain.gameObject);
        if (angleChain != null) Destroy(angleChain.gameObject);

        // wait for the break animation to play out
        yield return new WaitForSeconds(waitAfterBreak);

        // Inform the dialogue Manager that it can continue
        DialogueManager.Instance.AfterChains();
    }
}