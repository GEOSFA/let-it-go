=== loveDetachTry1 ===
= so_i_assume_there_was_a_time_love_was_in_interests
~ currentKnot = "love"
~ dialogueLabel = "responder"
So, I assume there was a time love was in your main interests ?
    * [In a way]
        ->loveDetachTry1.how_come_
    * [I didn't go after it, but eventually it found me]
        ->loveDetachTry1.do_you_consider_yourself_extrovert_introvert
    * [Yes, very involved with that sector in the past]
        ->loveDetachTry1.do_you_consider_yourself_extrovert_introvert
    * [I never had a love life, but eventually it was something that occupied my mind]
        ->loveDetachTry1.how_come_
= how_come_
~ currentKnot = "love"
~ dialogueLabel = "responder"
How come ?
* [I was mostly busy with other things]
    ->loveDetachTry1
* [I wished many times for one]
    ->loveDetachTry1.do_you_consider_yourself_extrovert_introvert
* [I didn't consider it that important]
    ->loveDetachTry1.what_do_you_think_is_more_important_than_that
* [I am just unlucky]
    ->loveDetachTry1.do_you_consider_yourself_extrovert_introvert
= do_you_consider_yourself_extrovert_introvert
~ currentKnot = "love"
~ dialogueLabel = "responder"
Do you consider yourself an introvert or an extrovert ?
* [Introvert]
    ->loveDetachTry1.can_you_tell_when_someone_is_interested_in_you
* [Extrovert]
    ->loveDetachTry1.can_you_tell_when_someone_is_interested_in_you
= can_you_tell_when_someone_is_interested_in_you
~ currentKnot = "love"
~ dialogueLabel = "responder"
Can you tell when someone is intrested in you?
* [If I like them, they probably like me back]
    ->loveCutscenes.try1_cutscene1
* [I believe in the power of being delusional and manifesting the one I want]
    ->loveCutscenes.try1_cutscene1
* [Usually yes, I read between the lines]
    ->loveCutscenes.try1_cutscene1
* [Not my strong point !]
    ->loveCutscenes.try1_cutscene1
= what_do_you_think_is_more_important_than_that
~ currentKnot = "love"
~ dialogueLabel = "responder"
What do you think is more important than that ?
* [In the end, nothing]
    ->loveDetachTry1.can_you_tell_when_someone_is_interested_in_you
* [Career]
    ->loveDetachTry1.thus_your_current_actions_i_assume
* [Friendship]
    ->loveDetachTry1.thus_your_current_actions_i_assume
* [Family]
    ->loveDetachTry1.thus_your_current_actions_i_assume
* [Education]
    ->loveDetachTry1.thus_your_current_actions_i_assume
= thus_your_current_actions_i_assume
~ currentKnot = "love"
~ dialogueLabel = "responder"
Thus, your current actions I assume ?
* [Yes]
    ->loveDetachTry1.can_you_tell_when_someone_is_interested_in_you
* [It's complicated, one isn't the result of the other]
    ->loveDetachTry1.can_you_tell_when_someone_is_interested_in_you
= who_is_that
~ currentKnot = "love"
~ dialogueLabel = "responder"
Who's that ?
* [They don't count]
    ->loveDetachTry1.i_assume_they_have_a_name
* [I forgot about them, I take it back]
    ->loveDetachTry1.i_assume_they_have_a_name
* [Point taken]
    ->loveDetachTry1.i_assume_they_have_a_name
= i_assume_they_have_a_name
~ currentKnot = "love"
~ dialogueLabel = "responder"
I assume they have a name they go by?
* [Kai]
    ->loveDetachTry1.and_where_can_we_find_them_now
* [Kai, they were friends with my cousin Alan]
    ->loveDetachTry1.and_where_can_we_find_them_now
* [Not my type is what I call them]
    ->loveDetachTry1.and_where_can_we_find_them_now
* [The one who didn't get the message]
    ->loveDetachTry1.and_where_can_we_find_them_now
= and_where_can_we_find_them_now
~ currentKnot = "love"
~ dialogueLabel = "responder"
And where can we find them now?
* [Happy with their partener]
    ->loveDetachTry1.i_assume_your_interaction_didnt_go_very_far
* [They aren't known as the settled down type, exploring I assume]
    ->loveDetachTry1.i_assume_your_interaction_didnt_go_very_far
* [Same as me... living the single life but different]
    ->loveDetachTry1.i_assume_your_interaction_didnt_go_very_far
= i_assume_your_interaction_didnt_go_very_far
~ currentKnot = "love"
~ dialogueLabel = "responder"
I assume your interaction didn't go very far ?
* [That's correct]
    ->loveDetachTry1.do_you_think_they_did_well_moving_on
* [They are a whole chapter, someone would consider it "The Kai Season" but yeah eventually they moved on]
    ->loveDetachTry1.do_you_think_they_did_well_moving_on
= do_you_think_they_did_well_moving_on
~ currentKnot = "love"
~ dialogueLabel = "responder"
Do you think they did well moving on ?
* [Yes]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "neck"
    ~ atLeastOneChainBrokeLov = true
    #CAMERA: SET UP: Love Init
    #ANIMATION: Love: Neck
    ->cutscenes
* [No]
    ->loveDetachTry1.break_all_chains_vs_attached
= break_all_chains_vs_attached
~ currentKnot = "career"
~ dialogueLabel = "responder"
They let it go, don't you think it's about time you do too ?
    + [It was hidden well, but I no longer wish to carry this on. It's heavy...]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ loveActive = false
    ~ allChainBrokenLov = true
    #CAMERA: SET UP: Love Init
    #ANIMATION: Love: All
    ->cutscenes
    + [They are proof of a version of me that I long for, I can't leave my part yet]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Love: None
    ->cutscenes

=== loveDetachTry2 ===
= next_try_sam
~ currentKnot = "love"
~ dialogueLabel = "responder"
The next try ? Sam.
    * [We were childhood friends after a while we realized that the idea we had of each other hadn't been updated for a while now]
        ->loveDetachTry2.then_we_have_jordan
    * [We were childhood friends, but no reciprocate feelings for more]
        ->loveDetachTry2.then_we_have_jordan
= then_we_have_jordan
~ currentKnot = "love"
~ dialogueLabel = "responder"
Then, we have Jordan. Why things didn't work out with you two?
* [Let's just say they had a to-do list with their everyday priorities and I was always last]
    ->loveDetachTry2.finally_nico
* [We both worked so many hours, barely seing each. At some point, we questioned whether there was any point]
    ->loveDetachTry2.finally_nico
= finally_nico
~ currentKnot = "love"
~ dialogueLabel = "responder"
And finally, Nico. What's wrong with them ?
* [Nothing really, but they couldn't accept my whole family - business situation]
    ->loveDetachTry2.how_did_you_take_it
* [They were normal, but my family was a wildcard. Eventually, they had to leave for their own good]
    ->loveDetachTry2.how_did_you_take_it
* [We were great, but our lives were so different eventually our paths didn't align]
    ->loveDetachTry2.how_did_you_take_it
= how_did_you_take_it
~ currentKnot = "love"
~ dialogueLabel = "responder"
How did you take it ?
* [With everything happening, I didn't have much space to process it. The answer is I don't know.]
    ->loveCutscenes.try2_cutscene1
* [Good...]
    ->loveCutscenes.try2_cutscene1
* [Not the best way, but eventually I got over it]
    ->loveCutscenes.try2_cutscene1
= no_crushes_no_flirting
~ currentKnot = "love"
~ dialogueLabel = "responder"
No crushes, no flirting, nothing..?
* [Family and Work responsibilities didn't leave much space for anything afterwards]
    ->loveCutscenes.try2_cutscene1
* [They were persuing me for so long that when they finally stopped it was so weird]
    ->loveCutscenes.try2_cutscene1
* [I was waiting for something new, but it never came]
    ->loveCutscenes.try2_cutscene1
= what_did_you_see
~ currentKnot = "love"
~ dialogueLabel = "responder"
What did you see ?
* [It was when things started to get heavy in other things too and I ended up alone]
    ->loveDetachTry2.did_things_got_better_eventually
* [I am known to feel everything fully, it's the only way things eventually pass]
    ->loveDetachTry2.did_things_got_better_eventually
* [I was alone again]
    ->loveDetachTry2.did_things_got_better_eventually
= did_things_got_better_eventually
~ currentKnot = "love"
~ dialogueLabel = "responder"
Did things got better eventually ?
* [I couldn't stand how quiet it got, so I had to distract myself constantly]
    ->loveDetachTry1.break_all_chains_vs_attached
* [Things that happened in other sectors of life wouldn't let a relationship bloom, so I benched that]
    ->loveDetachTry1.break_all_chains_vs_attached
* [I had to solve other stuff, so I got indifferent in love]
    ->loveDetachTry1.break_all_chains_vs_attached
* [In theory yes, but something feels off lately so I guess it was just a patch]
    ->loveDetachTry1.break_all_chains_vs_attached
    

=== loveDetachTry3 ===
= you_are_not_up_for_relationship_talk
~ currentKnot = "love"
~ dialogueLabel = "responder"
You're not up for relationship talk, so I'll roll with that. What is your favorite flower ?
    * [Cactus]
        ->loveDetachTry3.i_actually_know_a_couple_who_dont_like_those
    * [Sunflowers]
        ->loveDetachTry3.i_actually_know_a_couple_who_dont_like_those
    * [Roses, actually]
        ->loveDetachTry3.i_actually_know_a_couple_who_dont_like_those
    * [Passiflora]
        ->loveDetachTry3.i_actually_know_a_couple_who_dont_like_those
    * [Lily]
        ->loveDetachTry3.i_actually_know_a_couple_who_dont_like_those
= i_actually_know_a_couple_who_dont_like_those
~ currentKnot = "love"
~ dialogueLabel = "responder"
I actually know a couple people who don't like those at all
* [Really, what's not to like ?]
    ->loveDetachTry3.do_you_think_everyone_sees_the_same_thing
* [Then I guess we don't align with those people]
    ->loveDetachTry3.do_you_think_everyone_sees_the_same_thing
* [Accepted, their favorite might not be my cup of tea either]
    ->loveDetachTry3.not_everything_comes_in_pairs
* [Maybe they just need to find a person who likes them, tell them all about it and eventually if not change their mind, accept them as an option too]
    ->loveDetachTry3.not_everything_comes_in_pairs
= do_you_think_everyone_sees_the_same_thing
~ currentKnot = "love"
~ dialogueLabel = "responder"
Do you think everyone sees the same thing when they are looking at the flower ?
* [Our experiences different based on the previous experiences we had]
    ->loveCutscenes.try3_cutscene3
* [No]
    ->loveCutscenes.try3_cutscene3
* [It gets lost in translation sometimes]
    ->loveCutscenes.try3_cutscene3
* [Yes, there isn't much beyond the obvious]
    ->loveCutscenes.try3_cutscene3
= not_everything_comes_in_pairs
~ currentKnot = "love"
~ dialogueLabel = "responder"
So you say, not everything comes in pairs ?
* [We don't all have to like the exact same things, if that's what you mean]
    ->loveCutscenes.try3_cutscene3
* [More or less]
    ->loveCutscenes.try3_cutscene3
* [It's a pair of different types]
    ->loveCutscenes.try3_cutscene3
= ready_for_relationship_talk
~ currentKnot = "love"
~ dialogueLabel = "responder"
Ready to talk about relationships ?
* [Ok]
    ->loveDetachTry3.do_you_think_people_in_your_environment
* [Kind of, It still doen't explain how long I am alone]
    ->loveDetachTry3.do_you_think_people_in_your_environment
= do_you_think_people_in_your_environment
~ currentKnot = "love"
~ dialogueLabel = "responder"
Do you think people in your environment like the flowers you offer ?
* [There are hints to a negative answer]
    ->loveDetachTry3.why_havent_you_tried_another
* [I never thought about it]
    ->loveDetachTry3.why_havent_you_tried_another
* [There are hints to a positive answer]
    ->loveDetachTry1.break_all_chains_vs_attached
= why_havent_you_tried_another
~ currentKnot = "love"
~ dialogueLabel = "responder"
Why haven't you tried another environment ?
* [I tried everywhere is the same]
    ->loveDetachTry1.break_all_chains_vs_attached
* [I don't know where to go next]
    ->loveDetachTry3.but_no_more_carrying_rejection
* [My options are limited right now, but I'll keep it in mind]
    ->loveDetachTry3.but_no_more_carrying_rejection
* [I will]
    ->loveDetachTry3.but_no_more_carrying_rejection
= but_no_more_carrying_rejection
~ currentKnot = "love"
~ dialogueLabel = "responder"
But, no more carrying the rejection ?
* [I don't think I can stop feeling differently about that]
    ->loveDetachTry1.break_all_chains_vs_attached
* [Yes, I let go]
   ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ loveActive = false
    ~ allChainBrokenLov = true
    #CAMERA: SET UP: Love Init
    #ANIMATION: Love: All
    ->cutscenes