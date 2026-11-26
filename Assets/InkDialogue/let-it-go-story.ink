INCLUDE variables-let-it-go.ink
INCLUDE intro-let-it-go.ink


=== mainScene ===
#UI: ACTIVE: BackgroundDialogue
~ currentKnot = "mainScene"
~ dialogueLabel = "speaker"
What was I thinking before I close my eyes ?
-> wheelOfLife

=== wheelOfLife ===
~ currentKnot = "wheelOfLife"
{not familyActive && not loveActive && not educationActive && not careerActive && not friendshipActive: ->gameStagnant}
#CAMERA: SET UP: Player Init
#UI: ACTIVE: WheelContainer
// change variable value, according to spin the wheel UI
#STATE: WHEEL: lifeFactor
->DONE
= wheel_resolve
// responder changes after a couple rounds
~ responder = "{Unknown Voice|Familiar Voice|Familiar Voice|Inner Voice}"
~ familiarTxt = "{ |Can you recognize my voice now ? It's ok if you don't, there is still time. | What is so familiar about my tone ? I'll wait don't worry. |}"
{lifeFactor == "Family" && familyActive: -> family }
{lifeFactor == "Love" && loveActive: -> love}
{lifeFactor == "Education" && educationActive: -> education }
{lifeFactor == "Career" && careerActive: -> career}
{lifeFactor == "Friendship" && friendshipActive: -> friendship}
-> wheelOfLife

=== gameStagnant ===
~ currentKnot = "gameStagnant"
This is the Game Stagnant node
->wheelOfLife

=== family ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "family"
~ dialogueLabel = "responder"
{responder == "Familiar Voice":{familiarTxt}<>}This is the family node
~ familyActive = false
+ [BACK TO WHEEL]
->wheelOfLife

=== love ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "love"
~ dialogueLabel = "responder"
{responder == "Familiar Voice":{familiarTxt}<>}This is the love node
~ loveActive = false
+ [BACK TO WHEEL]
->wheelOfLife

=== education ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "education"
~ dialogueLabel = "responder"
{responder == "Familiar Voice":{familiarTxt}<>}This is the education node
~ educationActive = false
+ [BACK TO WHEEL]
->wheelOfLife

=== career ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "career"
~ dialogueLabel = "responder"
{responder == "Familiar Voice":{familiarTxt}<>}This is the career node
~ careerActive = false
+ [BACK TO WHEEL]
->wheelOfLife

=== friendship ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
{responder == "Familiar Voice":{familiarTxt}<>}This is the friendship node
~ friendshipActive = false
+ [BACK TO WHEEL]
->wheelOfLife