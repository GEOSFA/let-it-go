using System;
using System.Collections.Generic;
using Unity.VisualScripting;
using UnityEngine;
using UnityEngine.UI;

[Serializable]
public struct Emote
{
    public EmoteType type;
    public Sprite imageSprite;
}

[Serializable]
public struct Element2D
{
    public Element2DType type;
    public Sprite imageSprite;
}

[Serializable]
public struct Character2D
{
    public Character2DType type;
    public Sprite imageSprite;

}

public class Graphics2DManager : MonoBehaviour
{
    public static Graphics2DManager Instance;
    [SerializeField] private Image emoteLeft;
    [SerializeField] private Image emoteRight;
    [SerializeField] private Image elementLeft;
    [SerializeField] private Image elementRight;
    [SerializeField] private Image characterLeft;
    [SerializeField] private Image characterRight;
    [SerializeField] private List<Emote> emotes;
    [SerializeField] private List<Element2D> elements;
    [SerializeField] private List<Character2D> characters;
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
    public void LoadCharacter(string character, DialogueLabel dialogueLabel)
    {
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        bool isResponder = dialogueLabel == DialogueLabel.Responder;
        bool isCutSpeaker = dialogueLabel == DialogueLabel.CutSpeaker;
        bool isCutResponder = dialogueLabel == DialogueLabel.CutResponder;
        Sprite imageToLoad = null;
        foreach (Character2D character2D in characters)
        {
            if (character == character2D.type.ToString())
            {
                imageToLoad = character2D.imageSprite;
                break;
            }
        }
        if (imageToLoad != null) // only if you find the image
        {
            if (isSpeaker || isCutSpeaker)
            {
                characterLeft.sprite = imageToLoad;
                characterLeft.gameObject.SetActive(true);
            }
            else if (isResponder || isCutResponder)
            {
                characterRight.sprite = imageToLoad;
                characterRight.gameObject.SetActive(true);
            }
        }
    }

    public void LoadElement(string element, DialogueLabel dialogueLabel)
    {
        if (element != Element2DType.Clear.ToString())
        {
            bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
            bool isResponder = dialogueLabel == DialogueLabel.Responder;
            bool isCutSpeaker = dialogueLabel == DialogueLabel.CutSpeaker;
            bool isCutResponder = dialogueLabel == DialogueLabel.CutResponder;
            Sprite imageToLoad = null;
            foreach (Element2D element2D in elements)
            {
                if (element == element2D.type.ToString())
                {
                    imageToLoad = element2D.imageSprite;
                    break;
                }
            }
            if (imageToLoad != null) // only if you find the image
            {
                if (isSpeaker || isCutSpeaker)
                {
                    elementLeft.sprite = imageToLoad;
                    elementLeft.gameObject.SetActive(true);
                }
                else if (isResponder || isCutResponder)
                {
                    elementRight.sprite = imageToLoad;
                    elementRight.gameObject.SetActive(true);
                }
            }
        }
        else
        {
            HideElement(dialogueLabel);
        }
    }

    private void HideElement(DialogueLabel dialogueLabel)
    {
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        bool isResponder = dialogueLabel == DialogueLabel.Responder;
        bool isCutSpeaker = dialogueLabel == DialogueLabel.CutSpeaker;
        bool isCutResponder = dialogueLabel == DialogueLabel.CutResponder;

        if (isSpeaker || isCutSpeaker)
        {
            elementLeft.gameObject.SetActive(false);
        }
        else if (isResponder || isCutResponder)
        {
            elementRight.gameObject.SetActive(false);
        }

    }

    public void LoadEmote(string emote, DialogueLabel dialogueLabel)
    {
        HideEmote();
        if (emote == EmoteType.Clear.ToString())
        {
            return;
        }
        Debug.Log("++++++++++++++++++ emotes hidden");
        bool isSpeaker = dialogueLabel == DialogueLabel.Speaker;
        bool isResponder = dialogueLabel == DialogueLabel.Responder;
        bool isCutSpeaker = dialogueLabel == DialogueLabel.CutSpeaker;
        bool isCutResponder = dialogueLabel == DialogueLabel.CutResponder;
        Sprite imageToLoad = null;
        foreach (Emote emoteIcon in emotes)
        {
            if (emote == emoteIcon.type.ToString())
            {
                imageToLoad = emoteIcon.imageSprite;
                break;
            }
        }
        if (imageToLoad != null) // only if you find the image
        {
            if (isSpeaker || isCutSpeaker)
            {
                emoteLeft.sprite = imageToLoad;
                emoteLeft.gameObject.SetActive(true);
            }
            else if (isResponder || isCutResponder)
            {
                emoteRight.sprite = imageToLoad;
                emoteRight.gameObject.SetActive(true);
            }
        }
    }

    private void HideEmote()
    { // hide both
        emoteRight.sprite = null;
        emoteLeft.sprite = null;
        emoteRight.gameObject.SetActive(false);
        emoteLeft.gameObject.SetActive(false);
        Debug.Log("++++++++++++++++++ emotes hidden: " + emoteLeft.gameObject.activeInHierarchy + ", " + emoteRight.gameObject.activeInHierarchy);
    }
}
