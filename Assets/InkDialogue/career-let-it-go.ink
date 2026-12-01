=== careerDetachTry1 ===
= 3_years_wishes
~ currentKnot = "career"
~ dialogueLabel = "responder"
3 years is a long time, what was my wish to be before all that ?
    * [I wished for a different life]
    ->careerDetachTry1.do_you_still_wish
    * [I had spark before starting this job, despite the setbacks]
    ->careerDetachTry1.do_you_still_wish
    * [Felt like my brain was working before all this, now it's just stuck on the same things again and again]
    ->careerDetachTry1.do_you_still_wish
    
= do_you_still_wish
~ currentKnot = "career"
~ dialogueLabel = "responder"
Do you still wish for this ?
    * [Yes]
    ->careerDetachTry1.do_you_let_this_job_go
    * [No]
    ->careerDetachTry1.what_do_you_wish_for
= ask_anyways
~ currentKnot = "career"
~ dialogueLabel = "responder"
Ask anyway ?
    * [Yes]
    ->careerCutscenes.try1_cutscene1
    * [No]
    ->careerDetachTry1.stability_or_stagnation
    
= break_all_chains_vs_attached
~ currentKnot = "career"
~ dialogueLabel = "responder"
What do you wish to do ?
    + [It's time to let this job go]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ careerActive = false
    ~ allChainBrokenCar = true
    #CAMERA: SET UP: Career Init
    #ANIMATION: Career: All
    ->cutscenes
    + [I can't disappoint my family]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
    
= do_you_let_this_job_go
~ currentKnot = "career"
~ dialogueLabel = "responder"
Do you think it's time to let this job go ?
    * [Yes]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ careerActive = false
    ~ allChainBrokenCar = true
    #CAMERA: SET UP: Career Init
    #ANIMATION: Career: All
    ->cutscenes
    * [No]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
    
= what_do_you_wish_for
~ currentKnot = "career"
~ dialogueLabel = "responder"
What do you wish for ?
    * [This job]
    ->careerDetachTry1.stability_or_stagnation
    * [Something else]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "neck"
    ~ atLeastOneChainBrokeCar = true
    #CAMERA: SET UP: Career Init
    #ANIMATION: Career: Neck
    ->cutscenes
    
= stability_or_stagnation
~ currentKnot = "career"
~ dialogueLabel = "responder"
It looks like stability, could it be stagnation ?
    * [Yes]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "neck"
    ~ atLeastOneChainBrokeCar = true
    #CAMERA: SET UP: Career Init
    #ANIMATION: Career: Neck
    ->cutscenes
    * [No]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
    

=== careerDetachTry2 ===
= stuck_in_the_past
~ currentKnot = "career"
~ dialogueLabel = "responder"
Stuck in the past today ?
* [I am not sure my choice benefit me or Uncle Larry anymore]
    ->careerCutscenes.try2_cutscene1
* [I recalled some things today]
    ->careerDetachTry2.like_what
    
    
= which_desk_do_you_think_it_is
~ currentKnot = "career"
~ dialogueLabel = "responder"
Which desk do you think it is ?
* [At work]
    ->careerDetachTry2.what_were_you_doing_at_desk_work_at_this_hour
* [Home]
    ->careerDetachTry2.what_were_you_doing_at_desk_home_at_this_hour
    
= and_
~ currentKnot = "career"
~ dialogueLabel = "responder"
And ?
* [I let myself wonder a bit in a kind of delusional reality where things were different]
    ->careerDetachTry2.different_how
* [Nevermind, it was just a thought]
    ->careerDetachTry2.humour_me_it_is_just_a_thought
    
    
= what_were_you_doing_at_desk_work_at_this_hour
~ currentKnot = "career"
~ dialogueLabel = "responder"
What were you doing at your desk at work at this hour ?
* [More Work]
    ->careerDetachTry2.does_this_happen_often
* [I shut it down my computer, but didn't have the energy to go home. My eyes just closed]
    ->careerDetachTry2.does_this_happen_often 
    
= what_were_you_doing_at_desk_home_at_this_hour
~ currentKnot = "career"
~ dialogueLabel = "responder"
What were you doing on your desk at home at this hour ?
* [Took a peak in some job listings]
    ->careerDetachTry2.how_come
* [Wanted to go back to that hobby of mine]
    ->careerDetachTry2.how_come
    
= different_how
~ currentKnot = "career"
~ dialogueLabel = "responder"
Different how ?
* [I worked in other industry]
    ->careerCutscenes.try2_cutscene3
* [I had other connections outside of my family]
    ->careerDetachTry2.i_wont_tell_uncle_larry
* [I did things outside of work]
    ->careerCutscenes.try2_cutscene3
* [I wasn't responsible for everything]
    ->careerDetachTry2.i_wont_tell_uncle_larry
    
= humour_me_it_is_just_a_thought
~ currentKnot = "career"
~ dialogueLabel = "responder"
Humor me, it's just a thought
* [Things were different]
    ->careerDetachTry2.different_how
* [I don't want to talk about it]
    ->careerDetachTry2.i_wont_tell_uncle_larry
    
= does_this_happen_often
~ currentKnot = "career"
~ dialogueLabel = "responder"
Does this happen often ?
* [Yes]
    ->careerDetachTry2.i_wont_tell_uncle_larry
* [I can't recall]
    ->careerDetachTry2.i_wont_tell_uncle_larry
    
= how_come
~ currentKnot = "career"
~ dialogueLabel = "responder"
How come ?
* [It was just curiosity]
    ->careerDetachTry2.i_wont_tell_uncle_larry
* [I recalled some things today]
    ->careerDetachTry2.like_what
    
    
= like_what
~ currentKnot = "career"
~ dialogueLabel = "responder"
Like what ?
* [The amount of times I tried to organize things to the industry standards, but he refused to make any changes]
    ->careerCutscenes.try2_cutscene1
* [He doesn't have one employ that he isn't related to]
    ->careerCutscenes.try2_cutscene2
* [I can't remember the last time I had free time]
    ->careerCutscenes.try2_cutscene3
    
= i_wont_tell_uncle_larry
~ currentKnot = "career"
~ dialogueLabel = "responder"
I won't tell Uncle Larry, but do you think your situation still keep benefit you or Uncle Larry ?
* [I am just happy I have a job, I shouldn't occupy myself with these thoughts]
    ~ stagGrowthVal = 2
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
* [Do you think I am keeping him behind ?]
    ->careerCutscenes.try2_cutscene2
* [I am not entirely sure anymore]
    ->careerCutscenes.try2_cutscene1
    
= what_is_wrong_with_barbara
~ currentKnot = "career"
~ dialogueLabel = "responder"
What's wrong with Barbara ?
* [Later on, I realized she was another sibling without a job that of course Uncle Larry had to "save" offering her a "career opportunity"...smart as she was, she didn't stay long]
    ->careerDetachTry2.so_
* [She was a fast learner that's for sure, especially for a person that came in the busiest time of the year. But, when responsibilities rised and not the salary along with them she took everything I taught her and left]
    ->careerDetachTry2.so_
* [Nothing really. At the beginning, I was just hoping for a connection outside family. Then... well, I realized she was playing "useless" for a reason]
    ->careerDetachTry2.so_
* [Numbers don't aling much with her,  they persuaded her that this is her career. She left her studies for this... and eventually return to them]
    ->careerDetachTry2.so_
    
= what_about_your_people
~ currentKnot = "career"
~ dialogueLabel = "responder"
What about your people ?
* [I have a few]
    ->careerDetachTry2.what_advice_they_give_you
* [My environment drained them all out, the few that remain, I keep in the dark and just do small talk]
    ->careerDetachTry2.maybe_these_last_memories
* [I don't have any]
    ->careerCutscenes.try2_cutscene2
    
= so_
~ currentKnot = "career"
~ dialogueLabel = "responder"
so?
* [She was a hope that quickly got lost...]
    ->careerDetachTry2.is_that_how_you_wish_to_name_her
    
= what_advice_they_give_you
~ currentKnot = "career"
~ dialogueLabel = "responder"
What  advice they give you regarding your situation ?
* [They are telling me to leave, but I have a different opinion]
    ~ stagGrowthVal = 2
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
* [They are telling me to leave, I am slowly realizing they are right]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "arm"
    ~ atLeastOneChainBrokeCar = true
    #CAMERA: SET UP: Career Init
    #ANIMATION: Career: Arm
    ->cutscenes
* [They are in similar situations, we are making plans to leave, meanwhile we try to find the funny side in all this]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "arm"
    ~ atLeastOneChainBrokeCar = true
    #CAMERA: SET UP: Career Init
    #ANIMATION: Career: Arm
    ->cutscenes
* [They believe that's how life is]
    ~ stagGrowthVal = 2
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
    
= is_that_how_you_wish_to_name_her
~ currentKnot = "career"
~ dialogueLabel = "responder"
Is that how you wish to name her ?
* [Yes]
    ->careerDetachTry1.break_all_chains_vs_attached
* [... sometimes I call her "The one who slipped through the cracks"]
    ->careerDetachTry1.break_all_chains_vs_attached
    
= maybe_these_last_memories
Maybe these last memories, changed your mind ?
* [No]
    ~ stagGrowthVal = 2
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
* [Yes]
    ->careerDetachTry2.what_advice_they_give_you
    
    

=== careerDetachTry3 ===
= what_about_it
~ currentKnot = "career"
~ dialogueLabel = "responder"
What about it ?
* [How much do we benefit from each other ?]
    ->careerCutscenes.try3_cutscene1
* [I wish I could see his perspective]
    ->careerCutscenes.try3_cutscene1
* [How much do we hold each other back ?]
    ->careerCutscenes.try3_cutscene1
    
= what_did_the_autopsy_showed
~ currentKnot = "career"
~ dialogueLabel = "responder"
What did the autopsy showed ?
* [What's been hiding behind "I don't want to disappoint my family"]
    ->careerDetachTry3.can_you_finally_name_it
* [We did a lot of thinking and talking, maybe we should act on it ?]
    ->careerDetachTry3.can_you_finally_name_it
* [I am still contemplating the paradox]
    ->careerDetachTry3.what_about_it
    
= curious_about_this_world
~ currentKnot = "career"
~ dialogueLabel = "responder"
Curious about this world ?
* [Yes]
    ->careerDetachTry3.intresting
* [Not really, I am mostly looking for my way out of this]
    ->careerDetachTry3.intresting
    
= let_me_show_you
~ currentKnot = "career"
~ dialogueLabel = "responder"
Let me show you
* [ok]
->careerCutscenes.try3_cutscene1

= can_you_finally_name_it
~ currentKnot = "career"
~ dialogueLabel = "responder"
Can you finally name it ?
* [No, but something tell me to listen to my gut, that the answer is there]
    ->careerDetachTry3.what_did_you_get_about_larry
* [Fear]
    ->careerDetachTry3.fear_of
    
= fear_of
~ currentKnot = "career"
~ dialogueLabel = "responder"
Fear of ?
* [Them being right that this is my place, while I make an impulsive decision to leave]
    ->careerDetachTry3.what_did_you_get_about_larry
* [Failure and return exactly where I was 3 years ago]
    ->careerDetachTry3.what_did_you_get_about_larry
* [Their reaction and eventually staying alone]
    ->careerDetachTry3.what_did_you_get_about_larry
* [The unknown outside my comfort zone]
    ->careerDetachTry3.what_did_you_get_about_larry
* [Things actually get better once I leave and I miss it]
    ->careerDetachTry3.what_did_you_get_about_larry
* [Not knowing what to do if not this and who I am out of this]
    ->careerDetachTry3.what_did_you_get_about_larry
    
= what_did_you_get_about_larry
~ currentKnot = "career"
~ dialogueLabel = "responder"
What did you get about Larry ?
* [Show me]
    ->careerCutscenes.try3_cutscene1
* [It's clear I am holding him back too]
    ->careerCutscenes.try3_cutscene1
* [I am not there yet, haven't really figure stuff out]
    ->careerCutscenes.try3_cutscene1
    
= intresting
~ currentKnot = "career"
~ dialogueLabel = "responder"
Intresting! Where do you think we are ?
* [The Realm, that's how you called it...]
    ->careerDetachTry3.so_it_is_someones_creation
* [I don't know, seems familiar and well I have this deja vu feeling... you said "again"]
    ->careerDetachTry3.so_it_is_someones_creation
* [An other dimension ?]
    ->careerDetachTry3.so_it_is_someones_creation
    
= so_it_is_someones_creation
~ currentKnot = "career"
~ dialogueLabel = "responder"
so, it's someone's creation ?
* [probably...]
    ->careerDetachTry3.someone_made_it
* [How that's relevant with work ?]
    ->careerDetachTry3.someone_made_it
    
= someone_made_it
~ currentKnot = "career"
~ dialogueLabel = "responder"
someone made it, we talk about skills !
* [Someone made it ?]
    ->careerDetachTry3.who_
* [Yes, I got it...so mysterious !]
    ->careerDetachTry3.who_
    
= who_
~ currentKnot = "career"
~ dialogueLabel = "responder"
Who ?
* [...]
    ->careerDetachTry3.can_you_see_the_possibilities_now
    
= can_you_see_the_possibilities_now
~ currentKnot = "career"
~ dialogueLabel = "responder"
Can you see the possibilities now ?
* [Just tell me about Larry]
    ->careerDetachTry3.let_me_show_you
* [Like I didn't have enough mysteries in my head already ...]
    ->careerDetachTry3.can_you_finally_name_it