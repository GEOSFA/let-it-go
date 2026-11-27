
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
{responder == "Familiar Voice":{familiarTxt}<>}This is the career node 1
+ [BACK TO WHEEL]
->wheelOfLife
= detach_career_try_2
{responder == "Familiar Voice":{familiarTxt}<>}This is the career node 2
+ [BACK TO WHEEL]
->wheelOfLife
= detach_career_try_3
{responder == "Familiar Voice":{familiarTxt}<>}This is the career node 3
~ careerActive = false
+ [BACK TO WHEEL]
->wheelOfLife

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