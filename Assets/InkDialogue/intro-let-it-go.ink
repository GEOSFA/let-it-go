=== disclaimer ===
~ currentKnot = "disclaimer"
#UI: ACTIVE: BackgroundDialogue
The game explores introspective themes, including relationships, failure, personal struggle, self-doubt, growth and stagnation along with other difficult family, work or a person's broader environment circumstances, that may be emotially heavy or triggering for some players. Take care of yourself and step away if needed.

This is a work of fiction. Any resemblance to actual events, locales, or persons, living or dead, is purely coincidental.
-> introSelf

=== introSelf ===
~ currentKnot = "introSelf"
~ dialogueLabel = "speaker"
Where am I ?
-> introUnknownVoice


=== introUnknownVoice ===
~ currentKnot = "introUnknownVoice"
~ dialogueLabel = "responder"
#ELEMENT: CHARACTER: Voice
#UI: ACTIVE: CutsceneDialogue
Somewhere between dream and reality, welcome to the Realm.
You fell asleep on your desk ... again
+ [overthinking]
#SCENE: LOAD: MainScene
-> mainScene
+ [overwhelmed]
#SCENE: LOAD: MainScene
-> mainScene
+ [drained]
#SCENE: LOAD: MainScene
-> mainScene
+ [euphoric]
#SCENE: LOAD: MainScene
-> mainScene
+ [delusional]
#SCENE: LOAD: MainScene
-> mainScene
+ [daydreaming]
#SCENE: LOAD: MainScene
-> mainScene

