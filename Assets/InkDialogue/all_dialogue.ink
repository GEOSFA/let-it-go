VAR responder = "Unknown Voice"
VAR dialogueLabel = ""

=== introSelf ===
~ dialogueLabel = "speaker"
Where am I ?
-> introUnknownVoice

=== introUnknownVoice ===
# UI: ACTIVATE UI: ResponseDialogue
~ dialogueLabel = "responder"
Somewhere between dream and reality, welcome to the Realm.
You fell asleep on your desk ... again
+ [overthinking]
-> mainScene
+ [overwhelmed]
-> mainScene
+ [drained]
-> mainScene
+ [euphoric]
-> mainScene
+ [delusional]
-> mainScene
+ [daydreaming]
-> mainScene

=== mainScene ===
# UI: ANIMATION: TEXT: FADE AWAY
# SCENE: LOAD: MainScene
~ dialogueLabel = "speaker"
What was I thinking before I close my eyes ?
-> END