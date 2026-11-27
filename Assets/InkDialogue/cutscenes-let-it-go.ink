=== cutscenes ===
~ currentKnot = "cutscenes"
#UI: ACTIVE: Timeline
#STATE: TIMELINE: currentTimelinePoint
{currentTimelinePoint == 1 || currentTimelinePoint == 2 || currentTimelinePoint == -1 || currentTimelinePoint == -2:
    {currentTimelinePoint > 0: ->futureVisit}
    {currentTimelinePoint < 0: ->pastVisit}
}
{currentTimelinePoint < -4: ->gameStagnant}
-> wheelOfLife

=== futureVisit ==
#SCENE: LOAD: CutScene
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
~ currentKnot = "futureVisit"
{currentTimelinePoint == 1 && futureVisit.scene1 == 0: ->futureVisit.scene1}
{currentTimelinePoint == 2 && futureVisit.scene2 == 0: ->futureVisit.scene2}
-> wheelOfLife
= scene1
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "40s Self"
Slowly letting go of the heaviness I see. There are still a lot to be done, but why don't I entertain that curiosity of yours about the future ?
// should somehow make choices with the factors they have let go
->wheelOfLife
= scene2
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "60s Self"
...
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
You broken or something ?
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "60s Self"
You are judging... judge all you want ! I know you do ! I know everything that has already happened ! So, why don't you tell me what you wish to know ?
// should somehow make choices with the factors they have let go
->wheelOfLife

=== pastVisit ===
#SCENE: LOAD: CutScene
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
~ currentKnot = "pastVisit"
{currentTimelinePoint == -1 && pastVisit.scene1 == 0: ->pastVisit.scene1}
{currentTimelinePoint == -2 && pastVisit.scene2 == 0: ->pastVisit.scene2}
in past visit
-> wheelOfLife
= scene1
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Teen Self"
You are holding each other back ... you should let them go
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
They are going to help me go further !
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Teen Self"
How far can you go this heavy ? Because honestly I am bored ! I keep seeing the same scary movie again and again. They are more like zombies at this point...
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
->wheelOfLife
= scene2
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
I am free ! Yeeeah !
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
A child ?!
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
How jealous are you ?
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
Are you going to let any of these things down and come run with me ?
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
It doesn't exactly work like that in real life...
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
I met the old timer, they say it's possible ! This is your second chance, don't throw it away !
~ currentTimelinePoint = 0
->cutscenes

=== careerCutscenes ===
= try1_cutscene1
~ currentKnot = "careerCutscenes"
#SCENE: LOAD: CutScene
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
What are they thinking ? What do they need the days off for ? I already gave them the weekends... Are they looking for another job ?
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> careerDetachTry1.break_all_chains_vs_attached