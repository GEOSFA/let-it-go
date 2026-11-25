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
#STATE: WHEEL: wheelChoice

// responder changes after a couple rounds
~ responder = "{Unknown Voice|Familiar Voice|Familiar Voice|Inner Voice}"

{responder == "Familiar Voice": 
    ~ dialogueLabel = responder
    {Can you recognize my voice now ? It's ok if you don't, there is still time. | What is so familiar about my tone ? I'll wait don't worry.}<>
}

{lifeFactor == "Family" && familyActive: -> family }
{lifeFactor == "Love" && loveActive: -> love}
{lifeFactor == "Education" && educationActive: -> education }
{lifeFactor == "Career" && careerActive: -> career}
{lifeFactor == "Friendship" && friendshipActive: -> friendship}
-> END

=== gameStagnant ===
This is the Game Stagnant node
->END

=== family ===
This is the family node
-> END

=== love ===
This is the love node
-> END

=== education ===
This is the education node
-> END

=== career ===
This is the career node
-> END

=== friendship ===
This is the friendship node
-> END