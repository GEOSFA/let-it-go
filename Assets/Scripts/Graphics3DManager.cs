using System.Collections.Generic;
using UnityEngine;
using System;

public class Graphics3DManager : MonoBehaviour
{
    public static Graphics3DManager Instance; // singleton design pattern: one instance + global access point to it
    [SerializeField] List<FactorChains> factorChains;

    //------------------------------ GETTERS / SETTERS ------------------------------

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

    public void BreakChains(string factor, ChainType chain)
    {
        // search and break the right chain
        foreach (FactorChains factorChain in factorChains)
        {
            // Find the right factor
            if (factorChain.GetLifeFactor().ToString() == factor)
            {
                factorChain.BreakChains(chain);
                break;
            }
        }
    }

    // Start is called once before the first execution of Update after the MonoBehaviour is created
    void Start()
    {

    }

    // Update is called once per frame
    void Update()
    {

    }
}
