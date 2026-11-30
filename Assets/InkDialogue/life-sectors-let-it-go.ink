
=== family ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "family"
~ dialogueLabel = "responder"
{->detach_family_try_1 | ->detach_family_try_2 | ->detach_family_try_3}
= detach_family_try_1
{responder == "Familiar Voice":{familiarTxt}<>}This is the family node 1
+ [BACK TO WHEEL]
->wheelOfLife
= detach_family_try_2
{responder == "Familiar Voice":{familiarTxt}<>}This is the family node 2
+ [BACK TO WHEEL]
->wheelOfLife
= detach_family_try_3
{responder == "Familiar Voice":{familiarTxt}<>}This is the family node 3
~ familyActive = false
+ [BACK TO WHEEL]
->wheelOfLife

=== love ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "love"
~ dialogueLabel = "responder"
{->detach_love_try_1 | ->detach_love_try_2 | ->detach_love_try_3}
= detach_love_try_1
{responder == "Familiar Voice":{familiarTxt}<>}This is the love node 1
+ [BACK TO WHEEL]
->wheelOfLife
= detach_love_try_2
{responder == "Familiar Voice":{familiarTxt}<>}This is the love node 2
+ [BACK TO WHEEL]
->wheelOfLife
= detach_love_try_3
{responder == "Familiar Voice":{familiarTxt}<>}This is the love node 3
~ loveActive = false
+ [BACK TO WHEEL]
->wheelOfLife

=== education ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "education"
~ dialogueLabel = "responder"
{->detach_education_try_1 | ->detach_education_try_2 | ->detach_education_try_3}
= detach_education_try_1
{responder == "Familiar Voice":{familiarTxt}<>}This is the education node 1
+ [BACK TO WHEEL]
->wheelOfLife
= detach_education_try_2
{responder == "Familiar Voice":{familiarTxt}<>}This is the education node 2
+ [BACK TO WHEEL]
->wheelOfLife
= detach_education_try_3
{responder == "Familiar Voice":{familiarTxt}<>}This is the education node 3
~ educationActive = false
+ [BACK TO WHEEL]
->wheelOfLife

=== career ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "career"
~ dialogueLabel = "responder"
{->detach_career_try_1 | ->detach_career_try_2 | ->detach_career_try_3}
= detach_career_try_1
{responder == "Familiar Voice":{familiarTxt}<>}Career... The last couple of years you had some setbacks at work and you finally gave in and joined the family business after a series of rejection emails you received while trying to get a job on your own. It wasn't really your cup of tea, but you couldn't stay without a job much longer. That was 3 years ago. Uncle Larry welcomed you with open arms, you were good with numbers anyway.Lately, something bothers you inside, longing for something different and the days are heavier and heavier...
* [It's just a busy season... I had stability for 3 years now, why are you complaining ?]
    ** [I am tired, longing for something else]
    ->careerDetachTry1.3_years_wishes
    ** [Nevermind, stability is good]
    ->careerDetachTry1.stability_or_stagnation
* [3 years is a long time, what was my wish to be before all that ?]
    ->careerDetachTry1.3_years_wishes
* [I've been focused on work for the last 3 years, maybe I need a couple days off]
    Uncle Larry isn't known for giving days off... You are the only one he can count on anyways...
    ** [Ask Anyways]
    ->careerCutscenes.try1_cutscene1
    ** [You aren't wrong, the first year I was working 7/7]
    ->careerDetachTry1.ask_anyways

= detach_career_try_2
{responder == "Familiar Voice":{familiarTxt}<>}Your mind keeps returning to work... What's bothering you ? I thought we cleared things up and you made your decission.
* [Something feels off with my choice]
    ->careerDetachTry2.stuck_in_the_past
* [You said I fell asleep on my desk again, I must be tired]
    ->->careerDetachTry2.which_desk_do_you_think_it_is
* [I was thinking what my future would look like somewhere else]
    ->->careerDetachTry2.and_
    
= detach_career_try_3
{responder == "Familiar Voice":{familiarTxt}<>}Ok... Career again. Let's empty our mind, one last time. What's up ?
~ careerActive = false
* [I've been thinking my situation with Uncle Larry]
    ->careerDetachTry3.what_about_it
* [I've been thinking why I am not leaving]
    ->careerDetachTry3.what_did_the_autopsy_showed
* [I've been thinking about this dream and reality]
    ->careerDetachTry3.curious_about_this_world

=== friendship ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
{->detach_friendship_try_1 | ->detach_friendship_try_2 | ->detach_friendship_try_3}
= detach_friendship_try_1
{responder == "Familiar Voice":{familiarTxt}<>}This is the friendship node 1
+ [BACK TO WHEEL]
->wheelOfLife
= detach_friendship_try_2
{responder == "Familiar Voice":{familiarTxt}<>}This is the friendship node 2
+ [BACK TO WHEEL]
->wheelOfLife
= detach_friendship_try_3
{responder == "Familiar Voice":{familiarTxt}<>}This is the friendship node 3
~ friendshipActive = false
+ [BACK TO WHEEL]
->wheelOfLife