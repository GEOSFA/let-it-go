INCLUDE variables-let-it-go.ink

=== disclaimer ===
~ currentKnot = "disclaimer"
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
#UI: ACTIVE: CutsceneDialogue
Somewhere between dream and reality, welcome to the Realm.
You fell asleep on your desk ... again
+ [overthinking]
#SCENE: LOAD: MainScene
-> testMain
+ [overwhelmed]
#SCENE: LOAD: MainScene
-> testMain
+ [drained]
#SCENE: LOAD: MainScene
-> testMain
+ [euphoric]
#SCENE: LOAD: MainScene
-> testMain
+ [delusional]
#SCENE: LOAD: MainScene
-> testMain
+ [daydreaming]
#SCENE: LOAD: MainScene
-> testMain

=== testMain ===
~ currentKnot = "testMain"
This is a main test... with some text and some choices
+ [Some sentence here: choice]
->testMain2
+ [Some sentence here: choice, Some sentence here: choice, Some sentence here: choice, checking bigger sentences]
-> testMain2

=== testMain2 ===
~ currentKnot = "testMain2"
Checking what happens after choice selected in main UI
+ [some choice here]
-> DONE
+ [some bigger choice, testMain, testMain, testMain, testMain, testMain, testMain, testMain]
-> DONE
+ [some smaller choice]
-> DONE