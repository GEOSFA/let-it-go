=== cutscenes ===
~ currentKnot = "cutscenes"
#UI: ACTIVE: Timeline
#STATE: TIMELINE: currentTimelinePoint
-> wheelOfLife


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