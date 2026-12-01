=== friendshipDetachTry1 ===
= how_did_the_two_of_you_reunited
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
How did the two of you reunited ?
    * [It was after our high school reunion, then we just kept being in touch]
        ->friendshipDetachTry1.how_was_she_when_you_first_reunited
    * [She came by my Uncle's business and we run into each other]
        ->friendshipDetachTry1.how_was_she_when_you_first_reunited
    * [I saw a post of her on social media, I had to reach out]
        ->friendshipDetachTry1.did_you_end_up_meeting_in_person
    * [Social media showed her a memory from the high school trip and she reached out]
        ->friendshipDetachTry1.did_you_end_up_meeting_in_person
    * [I run into her on the bus one day, we said we should definetely catch up and we did]
        ->friendshipDetachTry1.how_was_she_when_you_first_reunited
= how_was_she_when_you_first_reunited
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
How was she when you first reunited at the event ?
* [She seemed happy like the old days, the circumstances didn't leave us much space to talk but that changed afterwards]
    ->friendshipDetachTry1.what_was_her_life_like
* [She seemed a bit less of her cheery self, who doesn't have a bad day ?!]
    ->friendshipDetachTry1.what_was_her_life_like
* [She changed a lot since high school]
    ->friendshipDetachTry1.what_was_her_life_like
= did_you_end_up_meeting_in_person
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Did you end up meeting in person
* [Not immediately, we had a couple chats, then one day it was "Do you want to go out for burgers today?". I don't remember who asked first]
    ->friendshipCutscenes.try1_cutscene1
* [Yes, she wanted to meet up the sooner I could]
    ->friendshipCutscenes.try1_cutscene1
= what_was_her_life_like
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
What was her life like ?
* [More or less a routine]
    ->friendshipCutscenes.try1_cutscene1
* [She seemed she had just come out of a long-term relationship]
    ->friendshipCutscenes.try1_cutscene1
* [Her life seemed perfect and full to be honest...at least how she described it]
    ->friendshipCutscenes.try1_cutscene1
= did_you_feel_weird_that_she_wanted_to_meet_you_all_of_a_sudden
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Did you feel weird that she wanted to meet all of a sudden ?
* [No, isn't this what old classmates do ?! She probably missed me]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [It was a bit weird to be honest, but I needed some company too desperately]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "neck"
    ~ atLeastOneChainBrokeFri = true
    #CAMERA: SET UP: Friendship Init
    #ANIMATION: Friendship: Neck
    ->cutscenes
    
= break_all_chains_vs_attached
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Do you consider her a friend ?
    + [I think it's time to let go of this perception about her]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ friendshipActive = false
    ~ allChainBrokenFri = true
    #CAMERA: SET UP: Friendship Init
    #ANIMATION: Friendship: All
    ->cutscenes
    + [Sometimes it's like there is only space for her, but yes she is my friend]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Friendship: None
    ->cutscenes
    
=== friendshipDetachTry2 ===
= what_do_you_think_she_is_up_to
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
What do you think, she is up to ?
    * [She is a social person, she is probably hanging out somewhere away from her phone. It happens]
        ->friendshipDetachTry2.has_she_ever_invited_you_to_any_work_things
    * [Maybe the agency sent her away again and she has no signal or data]
        ->friendshipDetachTry2.has_she_ever_invited_you_to_any_work_things
    * [She seems to have a new boyfriend]
        ->friendshipDetachTry2.how_long_it_has_been
= how_long_it_has_been
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
How long it's been ?
* [It's been a while but then again, she also has a new boyfriend every couple months]
    ->friendshipDetachTry2.at_least_when_the_two_meet
* [Last time I heard from her, it was 3 months ago when she returned from Vienna]
    ->friendshipDetachTry2.at_least_when_the_two_meet
= has_she_ever_invited_you_to_any_work_things
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Has she ever invited you to any work things ?
    * [No, but she said she can introduce me to some of her other firends]
        ->friendshipDetachTry2.have_you_been_out_with_her_new_friends
    * [Not really, she keeps personal and work interactions seperate]
        ->friendshipDetachTry2.have_you_been_out_with_her_new_friends
= have_you_been_out_with_her_new_friends
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
And have you been out with her new friends she supposed to introduce you to ?
* [Nobody brought it up yet, she suggested it, I don't want to intrude]
    ->friendshipDetachTry2.at_least_when_the_two_meet
* [Her friend groups seems to change regarding who she is dating, so who she considers a friend kind of change by month]
    ->friendshipDetachTry2.at_least_when_the_two_meet
* [Something always comes up, when we finally to meet and this time it's not from my side]
    ->friendshipDetachTry2.at_least_when_the_two_meet
= at_least_when_the_two_meet
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
At least, when the two of you meet up has the situation change at all ?
* [More or less the same]
    ->friendshipDetachTry2.do_you_think_by_any_chance
* [I don't keep score, among everything else, I am just happy I get out of work and the house]
    ->friendshipDetachTry2.do_you_think_by_any_chance
* [Sometimes, she asks back]
    ->friendshipDetachTry2.do_you_think_by_any_chance
= do_you_think_by_any_chance
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Do you think by any chance she doesn't know how to continue the conversation?
* [She is a social person, I don't think she has any issue with it]
    ->friendshipDetachTry2.loyal_or_not_a_priority
* [Maybe my conversations are starting to turn heavy like with the rest of my "friends"]
    ->friendshipDetachTry2.percentage
* [I think she tries to find common ground. Maybe that is why she shares all her experiences so loudly]
    ->friendshipDetachTry2.percentage
* [That would be quite the suprise, if true]
    ->friendshipDetachTry2.percentage
= loyal_or_not_a_priority
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Do you think she is loyal and looking out for who she'll introduce you to or do you think you aren't in her priorities right now ?
* [It's unknown, but out timelines seem to fade further and further away]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "neck"
    ~ atLeastOneChainBrokeFri = true
    #CAMERA: SET UP: Friendship Init
    #ANIMATION: Friendship: Neck
    ->cutscenes
* [probably not a priority]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [She is looking out for me]
    ->friendshipDetachTry1.break_all_chains_vs_attached
= percentage
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
if you had to give a percentage to how much effort each of you make to meet the other half way, what would be the number ?
* [50 - 50]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [70 - 30]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [10 - 90]
    ->friendshipDetachTry1.break_all_chains_vs_attached
    
=== friendshipDetachTry3 ===
= devils_advocate
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Let me be devil's advocate for you !
    * [Fine, but I am playing defense]
        ->friendshipCutscenes.try3_cutscene1
    * [No.. you always come up with the worst case scenario, even if it's not true]
        ->friendshipDetachTry3.how_far_in_the_future
= how_far_in_the_future
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
Let me be devil's advocate for you !
* [I dreamt of having other friends]
    ->friendshipDetachTry3.how_fo_these_other_friends_look_like
* [I daydreamed what it would look like if I stopped giving any attention and all I got was more time...]
    ->friendshipDetachTry3.what_would_it_take_for_you_to_let_her_go
= how_fo_these_other_friends_look_like
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
How do these other friends look like ?
* [Like her but more consistent]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [Completely different to her]
    ->friendshipDetachTry3.what_would_it_take_for_you_to_let_her_go
* [I didn't go further, it was more like "what if I had more options?]
    ->friendshipDetachTry3.what_would_it_take_for_you_to_let_her_go
= what_would_it_take_for_you_to_let_her_go
~ currentKnot = "friendship"
~ dialogueLabel = "responder"
What would it take for you to let her go ?
* [Something outside work or family that fills my time]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [One more reschedule]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [One more ignored text]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [A new friend]
    ->friendshipDetachTry1.break_all_chains_vs_attached
* [If you give me permission I will do it]
    ->friendshipDetachTry1.break_all_chains_vs_attached