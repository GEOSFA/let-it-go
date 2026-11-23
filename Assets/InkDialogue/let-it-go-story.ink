INCLUDE variables-let-it-go.ink

=== disclaimer ===
The game explores introspective themes, including relationships, failure, personal struggle, self-doubt, growth and stagnation along with other difficult family, work or a person's broader environment circumstances, that may be emotially heavy or triggering for some players. Take care of yourself and step away if needed.

This is a work of fiction. Any resemblance to actual events, locales, or persons, living or dead, is purely coincidental.
-> introSelf

=== introSelf ===
~ dialogueLabel = "speaker"
Where am I ?
-> introUnknownVoice


=== introUnknownVoice ===
~ dialogueLabel = "responder"
#UI: ACTIVE: CutsceneDialogue
Somewhere between dream and reality, welcome to the Realm.
You fell asleep on your desk ... again
+ [overthinking]
#SCENE: LOAD: MainScene
-> DONE
+ [overwhelmed]
#SCENE: LOAD: MainScene
-> DONE
+ [drained]
#SCENE: LOAD: MainScene
-> DONE
+ [euphoric]
#SCENE: LOAD: MainScene
-> DONE
+ [delusional]
#SCENE: LOAD: MainScene
-> DONE
+ [daydreaming]
#SCENE: LOAD: MainScene
-> DONE

