
=== family ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "family"
~ dialogueLabel = "responder"
{->detach_family_try_1 | ->detach_family_try_2 | ->detach_family_try_3}
= detach_family_try_1
{responder == "Familiar Voice":{familiarTxt}<>}Thoughts on your Family... I see.  As a kid, you always considered your relatives a close-knit family. As an adult, that opinion upgraded to maybe far too close, and upon your setback year and your unemployement, it took another turn. You are confused, yet still very involved, living with your family, your mother Loren, aunt Jenny, uncle Larry and your 3 cousins, Alan, Ben and Helen. Meanwhile, you also work at your Uncle's family business now.
* [I work all day, they are just supporting me with food and some chores around the house]
    ->familyDetachTry1.time_is_a_serious_issue
* [It's been a couple transition years, there's no shame to ask for help]
    ->familyDetachTry1.how_long_are_you_transitioning
* [They are comfortable with me, maybe far too comfortable... last time I needed some peace and quiet I sat by the train bridge for 3 hours in the middle of the night]
    ->familyDetachTry1.what_were_they_arguing_about
= detach_family_try_2
{responder == "Familiar Voice":{familiarTxt}<>}Family again... If you keep returning there must be something that isn't solved. Tell me the first thing that come to mind.
* [Something it's still heavy]
    ->familyDetachTry2.why_
* [You mentioned a desk before, I can't recall... what was on it ? It was the last thing I looked at before I close my eyes]
    ** [It was a cat plushie with a pink heart]
        ->familyDetachTry2.who_bought_it
    ** [my black rectangular backpack, I think I was trying to get in or out my laptop]
        ->familyDetachTry2.who_bought_it
    ** [A yellow pottery with white stripe at the bottom in shape of a hive with 2 bees carved on it]
        ->familyDetachTry2.who_bought_it
    ** [A keychain with a superhero figure]
        ->familyDetachTry2.who_bought_it
* [Where would I go, if I left ?]
    ->familyDetachTry2.what_are_your_options
= detach_family_try_3
{responder == "Familiar Voice":{familiarTxt}<>}Hi Stranger ! Here to discuss Family again ? Ok, let's give it another shot. What's up ?
~ familyActive = false
* [I've been thinking that last memory...My mind sometimes believes it was something different]
    ->familyDetachTry3.how_would_you_describe_the_situation
* [If what you showed me is true, then what other lies are they hiding ?]
    ->familyDetachTry3.care_for_an_exploration_in_the_past
* [We're between dream and reality, and all you show me are bad memories... I want to dream something positive for once !]
    ->familyDetachTry3.does_your_ideal_situation_include_living_with_your_family

=== love ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "love"
~ dialogueLabel = "responder"
{->detach_love_try_1 | ->detach_love_try_2 | ->detach_love_try_3}
= detach_love_try_1
{responder == "Familiar Voice":{familiarTxt}<>}Love... your current situation doesn't leave much space for it. Between unemployment, Family and Family business, let's just say, I am suprised you remember it exist as part of life. What caused just deep undiging in your single life ?
* [The absence of it probably]
    ->loveDetachTry1.so_i_assume_there_was_a_time_love_was_in_interests
* [My mind obviously goes to the least of my current problems ... defense mechanism against reality]
    ->loveDetachTry1.what_do_you_think_is_more_important_than_that
* [You said we are between dream and reality, let's just say I prefer to dream. I had enough of reality]
    ->loveDetachTry1.so_i_assume_there_was_a_time_love_was_in_interests
* [Anything unresolved eventually will come up]
    ->loveDetachTry1.so_i_assume_there_was_a_time_love_was_in_interests
= detach_love_try_2
{responder == "Familiar Voice":{familiarTxt}<>}Love... The wheel is definetely turning ! Let's cut to the chase. What followed Kai's events ?
* [A series of unfortunate events]
    ->loveDetachTry2.next_try_sam
* [Just quiet]
    ->loveDetachTry2.no_crushes_no_flirting
= detach_love_try_3
{responder == "Familiar Voice":{familiarTxt}<>}You look terrible ! Don't worry, I promise we'll explore Love one last time !
~ loveActive = false
* [Fine ! One last time ? Let's undig everything. Show me !]
    ->loveCutscenes.try3_cutscene1
* [... What did you say ? I wasn't listening. Roses on the Realm are so pretty]
    ->loveDetachTry3.you_are_not_up_for_relationship_talk

=== education ===
#UI: ACTIVE: MainDialogue
~ currentKnot = "education"
~ dialogueLabel = "responder"
{->detach_education_try_1 | ->detach_education_try_2 | ->detach_education_try_3}
= detach_education_try_1
{responder == "Familiar Voice":{familiarTxt}<>}Education... Back in Uni ! It's been a while since you were there. You passed from unemployment to an opportunity in the family business, while moving back home with them. Why now? Those were ... times
* [good]
    ->educationDetachTry1.suprisingly_aware_you_are
* [I am trying to forget]
    ->educationDetachTry1.suprisingly_aware_you_are
* [...]
    ->educationDetachTry1.far_too_long_to_remember
= detach_education_try_2
{responder == "Familiar Voice":{familiarTxt}<>}More thoughts on the Education System ? I thought student years were a closed chapter for you. I am all ears, don't worry !
* [I've been thinking about my thesis]
    ->educationDetachTry2.what_about_it_
* [It's the reference of the desk that got me ...]
    ->educationDetachTry2.what_were_you_really_doing_at_your_desk
* [How did I even decide to go in that field of study ?]
    ** [I realized it was an interest of mine, growing up]
        ->educationDetachTry2.any_regrets
    ** [Someone else picked it for me]
        ->educationDetachTry2.any_regrets
    ** [It was what I wanted to be since I was little]
        ->educationDetachTry2.any_regrets
    ** [Field of high demand in the market at that time]
        ->educationDetachTry2.any_regrets
    ** [Knowledge was what I was seeking, never thought of it as a career]
        ->educationDetachTry2.any_regrets
    ** [I wasn't accepted in my first choice and ended up there]
        ->educationDetachTry2.any_regrets
    ** [I like to play with my luck , gambled my options, destiny picked it for me]
        ->educationDetachTry2.any_regrets
= detach_education_try_3
{responder == "Familiar Voice":{familiarTxt}<>}Ready to unwind any last thoughts on Education ?
~ educationActive = false
* [I've been thinking how decissions I took back then brought a domino effect later on]
    ->educationDetachTry3.how_did_your_actions_back_then
* [I've been thinking about the guy from my class]
    ->educationDetachTry3.where_is_your_classmate_now
* [It's not about Education, I've been thinking why the Realm is spawned when I am at my desk ?]
    ->educationDetachTry3.you_spend_most_of_your_time_there_triggered_armchair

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
    ->careerDetachTry2.which_desk_do_you_think_it_is
* [I was thinking what my future would look like somewhere else]
    ->careerDetachTry2.and_
    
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
{responder == "Familiar Voice":{familiarTxt}<>}TFriendship... your current situation doesn't leave much space for it. Between unemployment, Family and  finally working in the Family business, keep in touch with any friends become hard. And as your aquaintaces moved on with their lives, yours pulled into a kind of isolation unable to keep up. Some people just never texted back, others are in your circle but you barely talk or hang out, but I am assuming that after all this, when you hear friendship only one person come in mind.
* [Yes, It's Nancy !]
    ->friendshipDetachTry1.how_did_the_two_of_you_reunited
* [How come she comes up now though ? Nancy and I  reunited during my studies. We used to go to high school together]
    ->friendshipDetachTry1.how_did_the_two_of_you_reunited
= detach_friendship_try_2
{responder == "Familiar Voice":{familiarTxt}<>}TFriendship troubles ? What is it ?
* [Come to think of it, I haven't heard from her in a while]
    ->friendshipDetachTry2.what_do_you_think_she_is_up_to
* [She hasn't replied in any of my messages again...]
    ->friendshipDetachTry2.what_do_you_think_she_is_up_to
= detach_friendship_try_3
{responder == "Familiar Voice":{familiarTxt}<>}Friendship... Where does your mind take you this time ?
~ friendshipActive = false
* [I am losing so much time dealing with all this]
    ->friendshipDetachTry3.devils_advocate
* [I've been thinking what it would look like if Nancy and I parted ways]
    ->friendshipDetachTry3.how_far_in_the_future