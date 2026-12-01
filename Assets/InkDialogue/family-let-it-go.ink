=== familyDetachTry1 ===
= time_is_a_serious_issue
~ currentKnot = "family"
~ dialogueLabel = "responder"
Time is a serious issue, are you sure it's only because of work ?
    * [Yes, what else it might be ?]
        ->familyDetachTry1.who_suggested_you_working
    * [Well 90% is work and maybe like 10%  helping family]
        ->familyDetachTry1.have_you_talked_to_your_family
    * [Well I go to work, which is technically family and then I return home that is also family... there is always someone needing something...]
        ->familyDetachTry1.who_suggested_you_working
        
= how_long_are_you_transitioning
~ currentKnot = "family"
~ dialogueLabel = "responder"
How long are you transitioning ?
* [Define transition ...?]
    ->familyDetachTry1.when_do_you_think_transition_ends
* [3 years more or less]
    ->familyDetachTry1.when_do_you_think_transition_ends
* [I am still transitioning]
    ->familyDetachTry1.when_do_you_think_transition_ends
= what_were_they_arguing_about
~ currentKnot = "family"
~ dialogueLabel = "responder"
What were they arguing about ?
* [I don't know, I didn't have the energy to sit and listen to them]
    ->familyDetachTry1.does_it_happen_often
* [It's like dreams, you never know the beginning, you are just spawn in the middle]
    ->familyDetachTry1.does_it_happen_often
* [My mother said an old story again mixing up elements and reversing roles, making sure she looks inocent and underpriviliged, which mad my uncle mad again]
    ->familyDetachTry1.does_it_happen_often
* [Sometimes they aren't arguing, they are just talking... but until you hear a laugh you don't know which one is it]
    ->familyDetachTry1.does_it_happen_often
    
= who_suggested_you_working
~ currentKnot = "family"
~ dialogueLabel = "responder"
Who suggested you working for your Uncle ?
* [Someone cornered me in a family dinner and the rest just pushed to an agreement]
    ->familyDetachTry1.what_usually_comes_after_it
* [My aunt]
    ->familyDetachTry1.what_usually_comes_after_it
* [My mother]
    ->familyDetachTry1.what_usually_comes_after_it
* [My Uncle]
    ->familyDetachTry1.what_usually_comes_after_it
    
= when_do_you_think_transition_ends
~ currentKnot = "family"
~ dialogueLabel = "responder"
When do you think transition ends ?
* [When I am stable]
    ->familyDetachTry1.i_thought_you_were_stable
* [I'll know when I get there]
    ->familyDetachTry1.i_thought_you_were_stable
* [I keep asking myself the same thing]
    ->familyDetachTry1.i_thought_you_were_stable
= does_it_happen_often
~ currentKnot = "family"
~ dialogueLabel = "responder"
Does it happen often ?
* [I've been so tired after work, I haven't noticed to be honest]
    ->familyDetachTry1.time_is_a_serious_issue
* [Quite often actually]
    ->familyDetachTry1.what_usually_comes_after_it
* [I don't think it's that often, they are usually very eager to help me]
    ->familyDetachTry1.who_suggested_you_working
= i_thought_you_were_stable
~ currentKnot = "family"
~ dialogueLabel = "responder"
I thought you were stable... home, job, people.. food. What do you think it's missing ?
* [Work offers stable income, but home is definitely a wildcard every day]
    ->familyDetachTry1.have_you_talked_to_your_family
* [I need time to think what stability means to me]
    ->familyDetachTry1.have_you_talked_to_your_family
* [Nothing, I shouldn't be complaining they help me now that I am having a hard time]
    ->familyDetachTry1.help_comes_with_strings_attached
    
= what_usually_comes_after_it
~ currentKnot = "family"
~ dialogueLabel = "responder"
What usually comes after it ?
* [Uncle Larry has business ideas he want to discuss  over dinner, according to him that's where the best meetings happen]
    ->familyDetachTry1.have_you_talked_to_your_family
* [Maybe my mom needs a small favour like me buying her cigarettes on my way home or do groceries the next day]
    ->familyDetachTry1.have_you_talked_to_your_family
* [Sometimes my aunt gets into my room without knocking, she doesn't do well with technology]
    ->familyDetachTry1.have_you_talked_to_your_family
* [Well sometimes my cousins babysit and some kids require more than one adult... so I help around it's not that I can sleep anyways]
    ->familyDetachTry1.have_you_talked_to_your_family
    
= have_you_talked_to_your_family
~ currentKnot = "family"
~ dialogueLabel = "responder"
Have you talked to your family about your situation ?
* [Yes]
    ->familyCutscenes.try1_cutscene1
* [No]
    ->familyDetachTry1.help_comes_with_strings_attached
= help_comes_with_strings_attached
~ currentKnot = "family"
~ dialogueLabel = "responder"
Help comes with strings attached ?
* [... part of me want to say yes]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "neck"
    ~ atLeastOneChainBrokeFam = true
    #CAMERA: SET UP: Family Init
    #ANIMATION: Family: Neck
    ->cutscenes
* [No, that's how families are. They help each other]
    ->familyDetachTry1.break_all_chains_vs_attached
= break_all_chains_vs_attached
~ currentKnot = "family"
~ dialogueLabel = "responder"
What do you wish to do ?
    + [I think it's about time I looked for my own house quietly]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ familyActive = false
    ~ allChainBrokenFam = true
    #CAMERA: SET UP: Family Init
    #ANIMATION: Family: All
    ->cutscenes
    + [I am confused, but my family knows me since the day I was born... I believe in them]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Family: None
    ->cutscenes
    

=== familyDetachTry2 ===
= why_
~ currentKnot = "family"
~ dialogueLabel = "responder"
Why?
* [Nothing changed, nothing will change. I don't think I can keep going like that]
    ->familyDetachTry2.how_long_since_you_did_something_you_enjoy
* [They say that they want me to be happy, but I am mostly not happy with their choices for me]
    ->familyDetachTry2.how_long_since_you_did_something_you_enjoy
= who_bought_it
~ currentKnot = "family"
~ dialogueLabel = "responder"
Who bought it ?
    * [I made it myself]
        ->familyDetachTry2.i_thought_you_didnt_have_time
    * [It was a birthday gift from a friend]
        ->familyDetachTry2.sound_like_they_knew_what_you_like
    * [My Uncle gifted it to me when I started working in the family business]
        ->familyDetachTry2.what_did_the_item_represent_to_them
= what_are_your_options
~ currentKnot = "family"
~ dialogueLabel = "responder"
What are your options ?
    * [Find my own place]
        ->familyDetachTry2.how_do_you_think_your_family_would_react
    * [I have no options, that's why I stay]
        ->familyDetachTry2.how_do_you_think_your_family_would_react
    * [Roomates with a stranger ? But I am not comfortable with that. Family > Strangers]
        ->familyDetachTry2.how_do_you_think_your_family_would_react
= how_do_you_think_your_family_would_react
How do you think your family would react in these thoughts ?
* [They'll probably get mad]
    ->familyCutscenes.try2_cutscene2
* [They seem relived that I am at home]
    ->familyCutscenes.try2_cutscene2
* [Indifferent, it doesn't affect them somehow]
    ->familyCutscenes.try2_cutscene2
= how_long_since_you_did_something_you_enjoy
~ currentKnot = "family"
~ dialogueLabel = "responder"
How long since you did something outside work and family that you enjoyed ?
* [I can't recall]
    ->familyDetachTry2.what_do_you_remember
* [It's been so long]
    ->familyDetachTry2.what_do_you_remember
* [It's probably not that long]
    ->familyDetachTry2.what_do_you_remember
= what_do_you_remember
~ currentKnot = "family"
~ dialogueLabel = "responder"
What do you remember ?
* [It takes a lot of energy for me to recall stuff from the past]
    ->familyCutscenes.try2_cutscene1
* [Show me]
    ->familyCutscenes.try2_cutscene1
* [Let me, show you]
    ->familyCutscenes.try2_cutscene1
= i_thought_you_didnt_have_time
~ currentKnot = "family"
~ dialogueLabel = "responder"
I thought you didn't have time for stuff like that, old hobby ?
* [yes, I missed it]
    ->familyDetachTry2.how_long_since_you_did_something_you_enjoy
* [Yes, I needed something to ground me]
    ->familyDetachTry2.how_long_since_you_did_something_you_enjoy
= sound_like_they_knew_what_you_like
~ currentKnot = "family"
~ dialogueLabel = "responder"
Sounds like they knew what you'd like !
* [They knew me better than my family]
    ->familyDetachTry2.do_you_agree_with_their_views
* [Luvky guess, I couldn't ask for a better friend but remembering such details isn't their strong point]
    ->familyDetachTry2.do_you_agree_with_their_views
= what_did_the_item_represent_to_them
~ currentKnot = "family"
~ dialogueLabel = "responder"
What did the item represent to them ?
* [Item = me]
    ->familyDetachTry2.do_you_agree_with_their_views
* [Item = symbol of this family]
    ->familyDetachTry2.do_you_agree_with_their_views
* [Item = my role in the family business]
    ->familyDetachTry2.do_you_agree_with_their_views
= do_you_agree_with_their_views
~ currentKnot = "family"
~ dialogueLabel = "responder"
Do you agree with their views?
* [No, that's actually why I left it behind. I can no longer keep it around and I was trying to figure out what to do with it]
    ->familyDetachTry2.that_is_why_you_keep_staying_with_them
* [I would go towards a different direction but I keep it as a reminder of them]
    ->familyDetachTry2.that_is_why_you_keep_staying_with_them
* [Their pick wasn't that successfull this time, but the thought counts]
    ->familyDetachTry2.that_is_why_you_keep_staying_with_them
* [Yes, it's on point]
    ->familyDetachTry2.that_is_why_you_keep_staying_with_them
* [I like what it represents, plus it's a way to have them around every day with you]
    ->familyDetachTry2.that_is_why_you_keep_staying_with_them
= that_is_why_you_keep_staying_with_them
~ currentKnot = "family"
~ dialogueLabel = "responder"
That's why you keep staying with them ?
* [I don't understand how that is relevant]
    ->familyCutscenes.try2_cutscene2
* [You are trying to prove a point in a mysterious way again ? Pics or it didn't happen]
    ->familyCutscenes.try2_cutscene2
* [My hands are quit tight right now... I am out of options]
    ->familyCutscenes.try2_cutscene2
= care_to_expand_on_this
~ currentKnot = "family"
~ dialogueLabel = "responder"
Care to expand on this ?
* [There is more than what meets the eye]
    ->familyDetachTry2.tell_me_what_you_just_witnessed
* [I have a lot to think about]
    ->familyDetachTry2.tell_me_what_you_just_witnessed
* [Now you are just making things up]
    ->familyDetachTry2.tell_me_what_you_just_witnessed
= tell_me_what_you_just_witnessed
~ currentKnot = "family"
~ dialogueLabel = "responder"
Tell me what have you just witnessed
* [Our situation works for all of us]
    ->familyDetachTry2.how_do_you_think_he_would_have_figure_it_out
* [The reasons they were so happy that I returned...]
    ->familyDetachTry2.how_do_you_think_he_would_have_figure_it_out
* [Nobody in my family say what they are actually thinking, they just agree depending on who they are across to]
    ->familyDetachTry2.how_is_your_uncle_with_your_grandparents
* [They act in the only way that is known to them]
    ->familyDetachTry2.how_is_your_uncle_with_your_grandparents
= how_is_your_uncle_with_your_grandparents
~ currentKnot = "family"
~ dialogueLabel = "responder"
How is your Uncle with your grandparents ?
* [When they got sick, he stopped working full time to take care of them, until they eventually passed away]
    ->familyDetachTry2.how_do_you_think_he_would_have_figure_it_out
* [He didn't have much back and forth with my grandparents. They weren't the easiest people in the world]
    ->familyDetachTry2.how_do_you_think_he_would_have_figure_it_out
* [None of his siblings helped, so when they got sick, she stepped in]
    ->familyDetachTry2.and_how_would_you_describe_him_now
* [It was expected of him, to stay back and take care of them as the oldest]
    ->familyDetachTry2.and_how_would_you_describe_him_now
= how_do_you_think_he_would_have_figure_it_out
~ currentKnot = "family"
~ dialogueLabel = "responder"
How do you think he would have figure out his situation if you weren't here ?
* [He'll had to go back and work full time]
    ->familyDetachTry2.and_how_would_you_describe_him_now
* [Things would be hard for him too, but he used to be independent and active, his brain would brainstorm something out]
    ->familyDetachTry2.and_how_would_you_describe_him_now
* [He wouldn't make it]
    ->familyDetachTry2.and_how_would_you_describe_him_now
* [He would be forced to figure out what he wants to do with his life, instead of taking care of me]
    ->familyDetachTry2.and_how_would_you_describe_him_now
= and_how_would_you_describe_him_now
~ currentKnot = "family"
~ dialogueLabel = "responder"
And how would you describe him now ?
* [He lives by the side that says how much we help each other, leaving the consequences of codependecy on the side]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "arm"
    ~ atLeastOneChainBrokeFam = true
    #CAMERA: SET UP: Family Init
    #ANIMATION: Family: Arm
    ->cutscenes
* [Come to think about it, I have never seen him this inactive. He is in stagnation.]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "arm"
    ~ atLeastOneChainBrokeFam = true
    #CAMERA: SET UP: Family Init
    #ANIMATION: Family: Arm
    ->cutscenes
* [He is resting, I could use some rest too]
    ->familyDetachTry1.break_all_chains_vs_attached
* [He is keeping his side of the bargain, as long as I am keeping mine]
    ->familyDetachTry1.break_all_chains_vs_attached
* [He is stable now]
    ->familyDetachTry1.break_all_chains_vs_attached
    
    

=== familyDetachTry3 ===
= how_would_you_describe_the_situation
~ currentKnot = "family"
~ dialogueLabel = "responder"
How would you describe the situation ?
* [I've spent too much energy and time here, I refuse to continue... let me out]
    ->familyDetachTry1.break_all_chains_vs_attached
* [Complicated]
    ->familyDetachTry3.does_your_ideal_situation_include_living_with_your_family
* [Being taken advantage of]
    ->familyDetachTry3.care_for_an_exploration_in_the_past
* [Manipulative]
    ->familyDetachTry3.care_for_an_exploration_in_the_past
* [A made up dream]
    ->familyDetachTry3.does_your_ideal_situation_include_living_with_your_family
= care_for_an_exploration_in_the_past
~ currentKnot = "family"
~ dialogueLabel = "responder"
Care for an exploration in the past ?
* [Here we go again... show me !]
    ->familyCutscenes.try3_cutscene1
* [Nevermind, figure of speech... I can't analyze any longer]
    ->familyDetachTry3.same_algorithm_same_data
* [I'm ready]
    ->familyCutscenes.try3_cutscene1
= does_your_ideal_situation_include_living_with_your_family
~ currentKnot = "family"
~ dialogueLabel = "responder"
Ok, but does your ideal situation include living with your family ?
* [yes]
    ->familyDetachTry3.staying_in_comfort_zone_ideal_situation
* [no]
    ->familyDetachTry3.care_for_an_exploration_in_the_past
= staying_in_comfort_zone_ideal_situation
~ currentKnot = "family"
~ dialogueLabel = "responder"
And, do you believe staying in your comfort zone is in the plans of your ideal situation ?
* [Yes]
    ->familyDetachTry3.same_algorithm_same_data
* [No]
    ->familyDetachTry3.care_for_an_exploration_in_the_past
= same_algorithm_same_data
~ currentKnot = "family"
~ dialogueLabel = "responder"
The same algorithm with the same data, we'll get you the same results
* [I wish to change the data]
    ->familyCutscenes.try3_cutscene3
* [I wish to change the algorithm]
    ->familyCutscenes.try3_cutscene3
= is_this_something_you_wish_to_experience
~ currentKnot = "family"
~ dialogueLabel = "responder"
Is this something you wish to experience in the future ?
* [Yes]
    ->familyDetachTry1.break_all_chains_vs_attached
* [No]
    ->familyDetachTry1.break_all_chains_vs_attached