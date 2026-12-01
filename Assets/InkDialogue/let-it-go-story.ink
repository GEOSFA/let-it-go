INCLUDE variables-let-it-go.ink
INCLUDE intro-let-it-go.ink
INCLUDE life-sectors-let-it-go.ink
INCLUDE career-let-it-go.ink
INCLUDE cutscenes-let-it-go.ink
INCLUDE family-let-it-go.ink
INCLUDE education-let-it-go.ink
INCLUDE love-let-it-go.ink
INCLUDE friendship-let-it-go.ink





=== mainScene ===
#UI: ACTIVE: BackgroundDialogue
~ currentKnot = "mainScene"
~ dialogueLabel = "speaker"
What was I thinking before I close my eyes ?
-> wheelOfLife

=== wheelOfLife ===
{not familyActive && not loveActive && not educationActive && not careerActive && not friendshipActive: ->gameStagnant}
~ currentKnot = "wheelOfLife"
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
~ dialogueLabel = "responder"
#UI: ACTIVE: BackgroundDialogue
{not familyActive && not loveActive && not educationActive && not careerActive && not friendshipActive: Stuck in a limbo.<>}
Seems like you need a reset, let's try one more time from the top.
-> DONE

=== gameGrowth ===
~ currentKnot = "gameGrowth"
#SCENE: LOAD: GrowthScene
#CAMERA: SET UP: Cutscene Init
#GAME: GROWTH
->DONE
