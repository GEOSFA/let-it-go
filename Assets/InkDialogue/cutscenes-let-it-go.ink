=== cutscenes ===
~ currentKnot = "cutscenes"
#UI: ACTIVE: Timeline
#STATE: TIMELINE: currentTimelinePoint
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Clear: right
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Voice
{currentTimelinePoint == 1 || currentTimelinePoint == 2 || currentTimelinePoint == -1 || currentTimelinePoint == -2:
    {currentTimelinePoint > 0: ->futureVisit}
    {currentTimelinePoint < 0: ->pastVisit}
}
{currentTimelinePoint < -2: ->gameStagnant}
-> wheelOfLife

=== futureVisit ===
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
~ currentKnot = "futureVisit"
{currentTimelinePoint == 1 && futureVisit.scene1 == 0: ->futureVisit.scene1}
{currentTimelinePoint == 2 && futureVisit.scene2 == 0: ->futureVisit.scene2}
-> wheelOfLife
= custom_choices
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: EMOTE: Thinking
#ELEMENT: CHARACTER: Self
I want to know about...
    * {(((not careerActive) and allChainBrokenCar) or atLeastOneChainBrokeCar) and (not exploredCar)} [my Career]
        ~ dialogueLabel = "cutscene_responder"
        #ELEMENT: EMOTE: Wise
        When you finally admitted that this job costed you more than it offered, you started handling things much differently. Uncle Larry was in his own world anyways... so you found sometime here and there to start developing other skills.
         {not careerActive: Quiting eventually became inevitable.}
         {not careerActive: With the few savings you had, you actually took advantage every minute you had, built your CV and started applying.}
         {not careerActive: It wasn't all roses, and the home situation didn't help, but eventually you grew strong ! I am still suprised of the creative ways you handled yourself in interviews with this CV. }
         Finally, you found something else. But more importantly you were more than ever ready to face whatever would come your way.
         ~ exploredCar = true
        {currentTimelinePoint == 2: ->gameGrowth}
        {currentTimelinePoint != 2: ->wheelOfLife}
    * {(((not familyActive) and allChainBrokenFam) or atLeastOneChainBrokeFam) and (not exploredFam)} [my Family]
        ~ dialogueLabel = "cutscene_responder"
        #ELEMENT: EMOTE: Wise
        Among other things, I know that the living situation in your mind was "saving some expenses", but sooner or later you realized that the environment didn't leave you any energy to do anything else. 
        You are leaving soon, to be honest...
        But a new one awaits for you nearby too.
        {familyActive: I wish I could tell you that they somehow changed and realized their impact on you when you left, but that would be a lie.}
        {familyActive: You no longer talk that much either... They got tired when you stopped picking up the phone with every little inconvenience that was happening since you left}
        Friends are now your Family ! And they are they best one you could ask for.
        Silence still sometimes gets you, but are getting used to it slowly !
        ~ exploredFam = true
        {currentTimelinePoint == 2: ->gameGrowth}
        {currentTimelinePoint != 2: ->wheelOfLife}
    * {(((not educationActive) and allChainBrokenEdu) or atLeastOneChainBrokeEdu) and (not exploredEdu)} [my Education]
        ~ dialogueLabel = "cutscene_responder"
        #ELEMENT: EMOTE: Wise
        You already know it, but you do most of the work alone anyways... You don't need a title or a degree, a grade and a number to tell you when you are doing a good job.
        While working on your new skills, you came across people with different backgrounds and eventually you understood that there is no right way to reach your success.
        Courses, youtube videos, some debates among friends, online communities and a background in a challenging field was all you required to realize that it's more about what interests you and in which environment, that really matters to you, you wish to be.
        ~ exploredEdu = true
        {currentTimelinePoint == 2: ->gameGrowth}
        {currentTimelinePoint != 2: ->wheelOfLife}
        * {(((not loveActive) and allChainBrokenLov) or atLeastOneChainBrokeLov) and (not exploredLov)} [my Love]
        ~ dialogueLabel = "cutscene_responder"
        #ELEMENT: EMOTE: Wise
        To be fair, you no longer care about these stuff ! 
        Haha !
        I won't tell what's coming ! But I will give you this.
        Whatever happened eventually is processed and slowly is healing. New environments bring new people.
        New identity, brings new people, new habits bring new people...
        You got the point, I thik. Whatever comes, whenever it comes, it's no longer anxiety that you have to say and do the right thing, but it's also not an indifference to cover loneliness.
        Upon opportunities that arise, you actually have the skills to pause and decide what you want to do with it.
        ~ exploredLov = true
        {currentTimelinePoint == 2: ->gameGrowth}
        {currentTimelinePoint != 2: ->wheelOfLife}
        * {(((not friendshipActive) and allChainBrokenFri) or atLeastOneChainBrokeFri) and (not exploredFri)} [my Friendship]
        ~ dialogueLabel = "cutscene_responder"
        #ELEMENT: EMOTE: Wise
        1 month from now, the bakery next to work, will close ! 
        In more or less 2 months further, an other owner will come around and open a bakery again.
        Don't think too much your old routines !
        Go and give it a try !
        Not what you expect, both pasteries and the employees.
        A job is not their entire identity, but treats are delicious.
        The baker girl will be your first friend, while you transition in other factors of your life.
        Rather intresting are the bakers !
        ~ exploredFri = true
        {currentTimelinePoint == 2: ->gameGrowth}
        {currentTimelinePoint != 2: ->wheelOfLife}

= scene1
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "40s Self"
#ELEMENT: CHARACTER: Self40s
#ELEMENT: EMOTE: Proud
Slowly letting go of the heaviness I see. There are still a lot to be done, but why don't I entertain that curiosity of yours about the future ?
->custom_choices
= scene2
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "60s Self"
#ELEMENT: CHARACTER: Self60s
#ELEMENT: EMOTE: Clear
...
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
You broken or something ?
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "60s Self"
#ELEMENT: CHARACTER: Self60s
#ELEMENT: EMOTE: Clear
You are judging... judge all you want ! I know you do ! I know everything that has already happened ! So, why don't you tell me what you wish to know ?
->custom_choices

=== pastVisit ===
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
~ currentKnot = "pastVisit"
{currentTimelinePoint == -1 && pastVisit.scene1 == 0: ->pastVisit.scene1}
{currentTimelinePoint == -2 && pastVisit.scene2 == 0: ->pastVisit.scene2}
-> wheelOfLife
= scene1
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Teen Self"
#ELEMENT: CHARACTER: TeenSelf
#ELEMENT: EMOTE: Sad
You are holding each other back ... you should let them go
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: HoldingOn
They are going to help me go further !
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Teen Self"
#ELEMENT: CHARACTER: TeenSelf
#ELEMENT: EMOTE: Zombie
How far can you go this heavy ? Because honestly I am bored ! I keep seeing the same scary movie again and again. They are more like zombies at this point...
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: EMOTE: Clear
...
->wheelOfLife
= scene2
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
#ELEMENT: CHARACTER: KidSelf
#ELEMENT: EMOTE: Happy
I am free ! Yeeeah !
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Confused
A child ?!
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
#ELEMENT: CHARACTER: KidSelf
#ELEMENT: EMOTE: Happy
How jealous are you ?
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
...
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
#ELEMENT: CHARACTER: KidSelf
#ELEMENT: EMOTE: Clear
Are you going to let any of these things down and come run with me ?
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Sad
It doesn't exactly work like that in real life...
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Kid Self"
#ELEMENT: CHARACTER: KidSelf
#ELEMENT: EMOTE: SecondChance
I met the old timer, they say it's possible ! This is your second chance, don't throw it away !
~ currentTimelinePoint = 0
//kid supposed to be giving you a second chance, but I worried since cutscene plays after the points are received meaning after the possible deactivation of a factor, that the player might just hit their last factor try. So kid had to activate at least 2 sectors again, since you need 2 points to reach to growth
// when are we doing this ? -> if only 2 active sectors or less

// check in inactive factors if at least one chain has been broken
// that means they broke 1 or 2, they still have 1 or 2 tries in each
// so let's asume the worse and say 1, but we should open 1 more factor
// but we don't want any of those that the player broke all the chains
// give them 1 sector randomly of those that are left if 2 or 1 remained, 
// or give 2 if none is active: 
// technically from those that active variable is false and breakAllChains variable is false
// build a list with all the inactive factors
    ~ temp inactive = ()
    {(not loveActive) && (not allChainBrokenLov): 
    ~inactive += Love
    }
    {(not careerActive) && (not allChainBrokenCar): 
    ~inactive += Career
    }
    {(not familyActive) && (not allChainBrokenFam): 
    ~inactive += Family
    }
    {(not educationActive) && (not allChainBrokenEdu): 
    ~inactive += Education
    }
    {(not friendshipActive) && (not allChainBrokenFri): 
    ~inactive += Friendship
    }
    
    // select 2 randomly
    ~ temp factor1 = LIST_RANDOM(inactive)
    ~ inactive -= factor1
    ~ temp factor2 = LIST_RANDOM(inactive)
    
    ~ temp selected = factor1 + factor2
    ~ temp selecFactor = LIST_RANDOM(selected)
    ~ temp totalInactive = LIST_COUNT(inactive)
    
    {( totalInactive >= 2) && (totalInactive < 5):
        {factor1 ? Love: 
        ~ loveActive = true
        }
        {factor1 ? Career: 
        ~ careerActive = true
        }
        {factor1 ? Family: 
        ~ familyActive = true
        }
        {factor1 ? Education: 
        ~ educationActive = true
        }
        {factor1 ? Friendship: 
        ~ friendshipActive = true
        }
    }
    
    {LIST_COUNT(inactive) == 5:
         // set only those 2 back true
         {selected ? Love: 
        ~ loveActive = true
        }
        {selected ? Career: 
        ~ careerActive = true
        }
        {selected ? Family: 
        ~ familyActive = true
        }
        {selected ? Education: 
        ~ educationActive = true
        }
        {selected ? Friendship: 
        ~ friendshipActive = true
        }
    }
->cutscenes

=== friendshipCutscenes ===
= try1_cutscene1
~ currentKnot = "friendshipCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Clear
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Burger: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
So, how are you ?
#ELEMENT: CHARACTER: Nancy
#ELEMENT: EMOTE: Happy
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
I am good ! It's been so long ! I am so happy we made it work !
Let's figure out, what we'll get, the waitress is coming.
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Happy
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
You travel a lot ! Where was your last travel ?
#ELEMENT: CHARACTER: Nancy
#ELEMENT: EMOTE: Happy
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
These burgers look delicious ! But they aren't like the ones, I had in Spain ~
I am on a nutrition plan, but no worries ! I'll call it a cheat day !
Speaking of healthy habits, I've been going to the gym
conscistently the last 3 years. 
#ELEMENT: EMOTE: Proud
Look at these guns !
Now, leg days are more active.
I started hiking. We camped by the lake last weekend, slept there and came back next day.
#ELEMENT: EMOTE: Happy
How awesome that is ?!
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Coo-
#ELEMENT: CHARACTER: Nancy
#ELEMENT: EMOTE: Happy
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
Did I showed you my bag ? It's new ! It's travel's agency annual gift ~
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Sad
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
You have a busy schedule ... I am in a kind of in a transition
#ELEMENT: CHARACTER: Nancy
#ELEMENT: EMOTE: Happy
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
It has happened to me in the past ... it's the worse ! I feel so great that I am out of this ~
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Sad
#ELEMENT: ELEMENT: Burger: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Right.
...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> friendshipDetachTry1.did_you_feel_weird_that_she_wanted_to_meet_you_all_of_a_sudden
= try3_cutscene1
~ currentKnot = "friendshipCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I am devoting all my time either to make plans or figure out why the plans don't work
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Devil
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
You sound like you are losing things.
So let me be the devil's advocate and ask:
"What do you gain in comparison to what you lose?"
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Devil
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
You are losing the minimum time you have to make plans with her
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Sad
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I am supposed to "gain" quality time with my friend, or at the very least some company
I lose more time and feeling more drained instead of boosted
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Devil
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
How would you spend your time if you didn't have plans with Nancy ?
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I would probably try to go back into an old hobby, listen to Uncle Larry nagging in the kitchen...
At the very least, a walk outside so I am not home
or even in worse case scenario, finish tasks at work
If we consider healthier habits, cook a meal, watch a movie or even develop a new skill
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Devil
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
And would you still do these things alone ?
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
Yes !
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Devil
#ELEMENT: ELEMENT: Justice: left
#ELEMENT: ELEMENT: Justice: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
Then why do you wait Nancy by the phone ?
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> friendshipDetachTry1.break_all_chains_vs_attached

=== loveCutscenes ===
= try1_cutscene1
~ currentKnot = "loveCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: DateSign: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> loveDetachTry1.who_is_that

= try2_cutscene1
~ currentKnot = "loveCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Tumbleweeds: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Tumbleweeds
#ELEMENT: ELEMENT: Clear: right
#ELEMENT: ELEMENT: Tumbleweeds: left
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
...
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Tumbleweeds
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Tumbleweeds: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Clear: right
#ELEMENT: ELEMENT: Tumbleweeds: left
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> loveDetachTry2.what_did_you_see

= try3_cutscene1
~ currentKnot = "loveCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: MusicNotes: left
#ELEMENT: ELEMENT: Armchair: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Confused
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
Is this Greek ?
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Thinking
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Confused
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
Do you even like this kind of music ?
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Angry
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I am trying out new things ...
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: Sad
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
I couldn't tell for sure, that it was you ...
You don't look like yourself.
It was really the last drop, wasn't it ?
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Sad
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I am moving on ...
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: SecondChance
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
Then they aren't welcomed here !
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
They aren't going to come anyways. In their version of the Realm, they are probably they hurt ones. I wouldn't join either.
#ELEMENT: CHARACTER: Voice
#ELEMENT: EMOTE: SecondChance
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
Getting your energy back already?
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: MusicNotes: left
#ELEMENT: ELEMENT: Armchair: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
No...
I'll stay here a bit longer.
...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> loveDetachTry1.break_all_chains_vs_attached
= try3_cutscene3
~ currentKnot = "loveCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Roses: left
#ELEMENT: ELEMENT: Armchair: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> loveDetachTry3.ready_for_relationship_talk

=== educationCutscenes ===
= try1_cutscene1
~ currentKnot = "educationCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Desk: left
#ELEMENT: ELEMENT: Night: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> educationDetachTry1.what_did_you_see

= try2_cutscene1
~ currentKnot = "educationCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: PC: left
#ELEMENT: ELEMENT: Night: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: TopClassGuy
#ELEMENT: EMOTE: Thinking
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Top Class Guy"
...
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Thinking
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: TopClassGuy
#ELEMENT: EMOTE: Done
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Top Class Guy"
Done !
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Confused
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: TopClassGuy
#ELEMENT: EMOTE: Done
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Top Class Guy"
Done !
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Confused
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
...
#ELEMENT: CHARACTER: TopClassGuy
#ELEMENT: EMOTE: Done
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Top Class Guy"
Done !
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Confused
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
In Progress...?
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> educationDetachTry2.do_you_think_he_was_smarter_and_better

= try3_cutscene1
~ currentKnot = "educationCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Voice
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Roses
#ELEMENT: ELEMENT: Roses: left
#ELEMENT: ELEMENT: Night: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = responder
...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> educationDetachTry3.beyond_the_roses

=== familyCutscenes ===
= try1_cutscene1
~ currentKnot = "familyCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Mother
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Groceries: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Mother"
It's not that much of a deal to do the groceries once in a while...
No big deal, I mean we let them stay here.
I get that they are working, but so does everyone else !
They act a bit selfish sometimes ...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> familyDetachTry1.break_all_chains_vs_attached

= try2_cutscene1
~ currentKnot = "familyCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: UncleLarry
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Angry
#ELEMENT: ELEMENT: Crafting: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
Still occupying yourself with this ?!
You are an adult now ! Company needs nothing but professionalism and seriousness !
Sometimes you act like a child !
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> familyDetachTry2.what_did_the_item_represent_to_them
= try2_cutscene2
~ currentKnot = "familyCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: UncleLarry
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: HoldingOn
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: PC: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
They finally accepted that the company is the only way !
You were right, it was the right call to keep pushing !
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Mother"
#ELEMENT: CHARACTER: Mother
#ELEMENT: EMOTE: HoldingOn
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: PC: right
Thank God, Jenny told me about your money issues ...
We are a family, plus we can't stay here for free !
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: HoldingOn
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: PC: right
Well for a while, your child considered otherwise ...
Like we didn't have dreams of our own ...
Eventually you understand that only through close connections you move on !
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Mother"
#ELEMENT: CHARACTER: Mother
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Night: left
#ELEMENT: ELEMENT: Water: right
Eventually you see the only realistic choice life offers you !
Plus, who is going to take care of us ? as we grow older
But let's keep it down a bit... They'll be here soon to get their regular night water bottle up to the room
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> familyDetachTry2.care_to_expand_on_this

= try3_cutscene1
~ currentKnot = "familyCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: UncleLarry
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Happy
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: PC: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
I am so proud of you ! We are family, now we are also work parteners !
I have no worry of this family's future anymore ! It's now in your hands !
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: PC: right
If he only knew how pressured I felt to take it ... 
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> familyDetachTry1.break_all_chains_vs_attached
= try3_cutscene2
~ currentKnot = "familyCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Window: left
#ELEMENT: ELEMENT: Peace: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Everything is so quiet...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> familyDetachTry3.is_this_something_you_wish_to_experience
= try3_cutscene3
~ currentKnot = "familyCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: UncleLarry
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Angry
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
What do you mean you aren't up for any more talk today ?
I was just trying to have a conversation ...
We can't even talk in this house anymore
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Mother"
#ELEMENT: CHARACTER: Mother
#ELEMENT: EMOTE: Angry
We weren't lucky enough to have our own space...!
I think you are a bit oversensitive with the sounds ... 
We are guests in this house and if you don't like the circumstances you are welcome to find somewhere else to stay !
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> familyDetachTry3.is_this_something_you_wish_to_experience

=== careerCutscenes ===
= try1_cutscene1
~ currentKnot = "careerCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: UncleLarry
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Angry
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
What are they thinking ? What do they need the days off for ? I already gave them the weekends... Are they looking for another job ?
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> careerDetachTry1.break_all_chains_vs_attached

= try2_cutscene1
~ currentKnot = "careerCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Clear: PC
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I did some reasearch, and it seems like most companies nowadays are getting CRMs
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Confused
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: PC: right
What do we need the CRM for ?
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Wise
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
It's a Customer Relationship Management System. As our clients grow, I think it'll be safer to have a system instead of an EXCEL...
That accident with the passwords was no joke either... we should take this seriously.
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Happy
Nonsense ! We know our clients by their first name ! It's company's main slogan !
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> careerDetachTry1.break_all_chains_vs_attached
= try2_cutscene2 
~ currentKnot = "careerCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Finally a new employee ! Someone I don't know!
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Clear
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Clear: right
This is Barbara. You haven't met her yet. She is your 4th cousin, from your mother's side.
Your aunt's Lisa's daughter ! She'll be working with us from now on.
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Hi Barbara, nice to meet you ! Which department are you going to work on ?
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Barbara"
#ELEMENT: CHARACTER: Barbara
#ELEMENT: EMOTE: Confused
Hi.. whichever department you assign me to...
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Clear
She doesn't know much, but you can teach her !
#ELEMENT: EMOTE: Happy
Smile ! You've been asking for help for months !
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> careerDetachTry2.what_is_wrong_with_barbara
= try2_cutscene3 
~ currentKnot = "careerCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Clear: left
#ELEMENT: ELEMENT: Clear: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Uncle Larry, tomorrow I'll come a bit late at work
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Angry
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Clear: right
And why I may ask ? The tasks won't be processed on their own ...
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Clear
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Groceries: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Well, I've been meaning to get some groceries... I am staying so late every day.
I haven't managed to do any groceries all week...
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Clear
No, your mother does the groceries... ! I need you early actually tomorrow !
#ELEMENT: CHARACTER: Self
#ELEMENT: EMOTE: Sad
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
Mother actually has been postpoining it all week...
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> careerDetachTry2.what_about_your_people

= try3_cutscene1
~ currentKnot = "careerCutscenes"
#SCENE: LOAD: CutScene
#ELEMENT: EMOTE: Clear
#ELEMENT: CHARACTER: Self
#UI: ACTIVE: CutsceneDialogue
#CAMERA: SET UP: Cutscene Init
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I think we help each other
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
I think we help each other
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
He needs help with work and I need to make a living
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
I don't have to interview at all, or worry about employee market standards 
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I am helping family, nobody would sit these many extra hours and this company is providing for the whole family
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
I pay the minimum, plus I don't have to plan ahead or worry about communication. We can always continue the conversation at home
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
~ dialogueLabel = "cutscene_speaker"
~ cutscene_speaker = "Self"
I am developing my leadership skills, while he worries about keeping the company standing
~ dialogueLabel = "cutscene_responder"
~ cutscene_responder = "Uncle Larry"
#ELEMENT: CHARACTER: UncleLarry
#ELEMENT: EMOTE: Thinking
#ELEMENT: ELEMENT: Work: left
#ELEMENT: ELEMENT: Work: right
Most of my life is around work anyways, I don't split my time or make a schedule
#SCENE: LOAD: MainScene
#CAMERA: SET UP: Player Init
-> careerDetachTry1.break_all_chains_vs_attached