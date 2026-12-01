=== educationDetachTry1 ===
= suprisingly_aware_you_are
~ currentKnot = "education"
~ dialogueLabel = "responder"
Suprisingly aware you are !
    * [It was quite the experience !]
        ->educationDetachTry1.it_reminds_you_of_your_situation
    * [If I say yes, will you go away ?]
        ->educationDetachTry1.it_reminds_you_of_your_situation
    * [That's just what my brain brought up, thinking about it]
        ->educationDetachTry1.it_reminds_you_of_your_situation
= far_too_long_to_remember
~ currentKnot = "education"
~ dialogueLabel = "responder"
Far too long to remember ?
    * [No, I just don't want to open this subject neccessarily]
        ->educationDetachTry1.it_reminds_you_of_your_situation
    * [Yes, things are a bit blurry]
        ->educationDetachTry1.care_for_an_exploration_of_the_past
= it_reminds_you_of_your_situation
~ currentKnot = "education"
~ dialogueLabel = "responder"
It reminds you of yur situation now ?
* [They are quite similar]
    ->educationDetachTry1.care_for_an_exploration_of_the_past
* [They are far too different]
    ->educationDetachTry1.care_for_an_exploration_of_the_past
= care_for_an_exploration_of_the_past
~ currentKnot = "education"
~ dialogueLabel = "responder"
Care for an exploration of the past ?
* [Even if I say no, you'll still show... you seem persistent !]
    ->educationCutscenes.try1_cutscene1
* [It's far too long... what's your point opening it again ?]
    ->educationCutscenes.try1_cutscene1
* [Fine]
    ->educationCutscenes.try1_cutscene1
= what_did_you_see
~ currentKnot = "education"
~ dialogueLabel = "responder"
What did you see?
* [It's me ! Another all nighter for studying... I am slow, you got me !]
    ->educationDetachTry1.any_interest_in_the_field_of_study
* [End of semester, exams, leaving things last minute as always]
    ->educationDetachTry1.any_interest_in_the_field_of_study
* [Sitting at my desk, studying something. It wasn't in the curriculeum, but I couldn't stop working on it]
    ->educationDetachTry1.any_interest_in_the_field_of_study
* [I returned home late and drunk, I wasn't sure where the bed was, so I sat at the chair]
    ->educationDetachTry1.any_interest_in_the_field_of_study
= any_interest_in_the_field_of_study
~ currentKnot = "education"
~ dialogueLabel = "responder"
Any interest in your field of study ?
* [Mostly no]
    ->educationDetachTry1.were_you_good_at_it
* [Mostly yes]
    ->educationDetachTry1.were_you_good_at_it
= were_you_good_at_it
~ currentKnot = "education"
~ dialogueLabel = "responder"
Were you good at it ?
* [Mostly yes]
    ->educationDetachTry1.how_do_you_know
* [Mostly no]
    ->educationDetachTry1.how_do_you_know
= how_do_you_know
~ currentKnot = "education"
~ dialogueLabel = "responder"
How do you know ?
* [I graduated early]
    ->educationDetachTry1.any_other_high_achiever_in_your_class
* [Who cares if I was good at it or not, interest is what matters]
    ->educationDetachTry1.top_guy_different_views
* [My gut was giving me some hints]
    ->educationDetachTry1.and_you_believed_it
* [Why assume the opposite ?]
    ->educationDetachTry1.any_other_high_achiever_in_your_class
* [People kept telling me that I was good / bad at it]
    ->educationDetachTry1.and_you_believed_it
= and_you_believed_it
~ currentKnot = "education"
~ dialogueLabel = "responder"
And you believed it ?
* [You disagree?]
    ->educationDetachTry1.who_was_top_of_your_class
* [It aligned with logic too]
    ->educationDetachTry1.top_guy_different_views
* [I had trust in them]
    ->educationDetachTry1.top_guy_different_views
= any_other_high_achiever_in_your_class
~ currentKnot = "education"
~ dialogueLabel = "responder"
Any other "high-achievers" in your class ?
* [It's a competitive environment, so there were some pretty hardcore students]
    ->educationDetachTry1.who_was_top_of_your_class
* [I was trying my best, but I wasn't paying much attention. I don't know]
    ->educationDetachTry1.top_guy_different_views
* [You don't have to be ironic]
    ->educationDetachTry1.who_was_top_of_your_class
* [Those that knew what they wanted to do in their life]
    ->educationDetachTry1.who_was_top_of_your_class
= who_was_top_of_your_class
~ currentKnot = "education"
~ dialogueLabel = "responder"
Who was top of your class ?
* [It was a guy, I didn't work with him on any assignments but you could tell  his skills from afar]
    ->educationDetachTry1.what_do_you_think_about_grades
* [Ok, point taken ! I don't think I want to talk about him]
    ->educationDetachTry1.what_do_you_think_about_grades
* [A guy, I had actually worked with him in group assignments]
    ->educationDetachTry1.what_do_you_think_about_grades
= top_guy_different_views
~ currentKnot = "education"
~ dialogueLabel = "responder"
Do you think the guy that was top of your class had the same views as you ?
* [Yes]
    ->educationDetachTry1.what_do_you_think_about_grades
* [No]
    ->educationDetachTry1.what_do_you_think_about_grades
= what_do_you_think_about_grades
~ currentKnot = "education"
~ dialogueLabel = "responder"
What do you think about grades ?
* [They are an objective way to measure progress and skills]
    ->educationDetachTry1.break_all_chains_vs_attached
* [They don't always represent the skills or the potential of a student]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "neck"
    ~ atLeastOneChainBrokeEdu = true
    #CAMERA: SET UP: Education Init
    #ANIMATION: Education: Neck
    ->cutscenes
* [It's a rigid system, but they need something for equal evalutation. What else could they they possibly do ?]
    ->educationDetachTry1.break_all_chains_vs_attached
* [I haven't thought about grades in a long time, it's something that doesn't exist outside the academic environment]
    ->educationDetachTry1.break_all_chains_vs_attached
* ["E" is for "Effort" and it doesn't count if results aren't tangible]
    ->educationDetachTry1.break_all_chains_vs_attached
= break_all_chains_vs_attached
~ currentKnot = "education"
~ dialogueLabel = "responder"
Has your view on what success and progress mean changed ?
    + [Yes, perfection isn't the goal anymore. Even missteps are part of the process]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ educationActive = false
    ~ allChainBrokenEdu = true
    #CAMERA: SET UP: Education Init
    #ANIMATION: Education: All
    ->cutscenes
    + [I don't question it. It is what it is]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Education: None
    ->cutscenes
    

=== educationDetachTry2 ===
= what_about_it_
~ currentKnot = "education"
~ dialogueLabel = "responder"
What about it ?
    * [It was the hardest thing I did in my undergraduate studies]
        ->educationDetachTry2.what_did_the_guy_top_of_class_pick
    * [Not sure if my choice back then had any actual meaning]
        ->educationDetachTry2.what_did_you_pick
    * [I made such a big deal back then, but that's not the field or the career I am currently at]
        ->educationDetachTry2.what_did_you_pick
= what_were_you_really_doing_at_your_desk
~ currentKnot = "education"
~ dialogueLabel = "responder"
What were you really doing at your desk that night ?
* [I was working on my thesis]
    ->educationDetachTry2.any_other_fog_lifted
* [I was taking a break from an assignment, contemplating what I am doing with my life 3 a.m.]
    ->educationDetachTry2.any_other_fog_lifted
* [It was a group assignment with many interconnected parts and a lot of challenging communication between me and my teamate]
    ->educationDetachTry2.any_other_fog_lifted
= any_regrets
~ currentKnot = "education"
~ dialogueLabel = "responder"
Any regrets ?
* [Yes]
    ->educationDetachTry2.future_look_like_if_picked_something_else
* [No]
    ->educationDetachTry2.what_do_you_think_matters_the_most
= any_other_fog_lifted
~ currentKnot = "education"
~ dialogueLabel = "responder"
Any other fog that has been lifted ?
* [I worked with the guy top of my class in assignments and I am ready to talk about it]
    ->educationDetachTry2.how_was_your_collboration
* [I worked with the guy that was top of my class in  group assignments. Since then he become my standard of work and I always tried to catch up with him]
    ->educationDetachTry2.how_was_your_collboration
= what_did_you_pick
~ currentKnot = "education"
~ dialogueLabel = "responder"
What did you pick ?
* [Something uncommon. My supervisor said I could do it, but I had to research on my own. It wasn't his field.]
    ->educationDetachTry2.what_did_the_guy_top_of_class_pick
* [I changed my subject twice, I couldn't decide]
    ->educationDetachTry2.what_did_the_guy_top_of_class_pick
* [A hard subject, but I really wanted to learn more about it]
    ->educationDetachTry2.what_did_the_guy_top_of_class_pick
= what_did_the_guy_top_of_class_pick
~ currentKnot = "education"
~ dialogueLabel = "responder"
What did the guy that was top of the class picked ?
* [The simpliest he could get, he was so burned out from the semesters]
    ->educationDetachTry2.how_was_your_collboration
* [A subject related to a high demand market. His supervisor was also quite flexible]
    ->educationDetachTry2.how_was_your_collboration
* [A subject related to the field he was more knowledgable to. He said it didn't matter if it wasn't intresting, he had to graduade early and good grades]
    ->educationDetachTry2.how_was_your_collboration
= how_was_your_collboration
~ currentKnot = "education"
~ dialogueLabel = "responder"
How was your collaboration in group assignments with him ?
* [He always knew what to do and the best way to go about it]
    ->educationCutscenes.try2_cutscene1
* [He once did 90% of the assignment on his own, so our average grade don't get messed up]
    ->educationCutscenes.try2_cutscene1
* [It must have been good, we were a team more than once]
    ->educationCutscenes.try2_cutscene1
* [He worried one grade can mess up his next chapters, so sometimes he took over most of the space. Making sure everything was perfect]
    ->educationCutscenes.try2_cutscene1
= what_do_you_think_matters_the_most
~ currentKnot = "education"
~ dialogueLabel = "responder"
What do you think matters the most ?
* [impeccable results]
    ->educationDetachTry2.what_were_you_really_doing_at_your_desk
* [process of learning something new]
    ->educationDetachTry2.what_were_you_really_doing_at_your_desk
= future_look_like_if_picked_something_else
~ currentKnot = "education"
~ dialogueLabel = "responder"
What would your future looked like if you have picked something else ?
* [Different career definetely]
    ->educationDetachTry2.what_were_you_really_doing_at_your_desk
* [Now that I think about it, I would have missed so many other experiences]
    ->educationDetachTry2.what_were_you_really_doing_at_your_desk
* [The grass is always greener on the other side of the fence]
    ->educationDetachTry2.what_were_you_really_doing_at_your_desk
= do_you_think_he_was_smarter_and_better
~ currentKnot = "education"
~ dialogueLabel = "responder"
Do you think he was smarter and better than you or did he had access on information sooner ?
* [He was smarter, but he also studied a lot. Way ahead of the rest of the class]
    ->educationDetachTry2.do_you_think_he_has_experienced_failure
* [He was focused on his goal, since he knew what he wanted. It was just that the rest of us couldn't keep up creating a gap between us]
    ->educationDetachTry2.do_you_think_he_has_experienced_failure
* [He prepared for the courses before they even begin, definetely not a beginner when everyone else had just started]
    ->educationDetachTry2.do_you_think_he_has_experienced_failure
= do_you_think_he_has_experienced_failure
~ currentKnot = "education"
~ dialogueLabel = "responder"
Do you think he has ever experienced failure ?
* [He must have, who hasn't ?]
    ->educationDetachTry2.what_if_he_came_across_unfamiliar
* [Not really]
    ->educationDetachTry2.what_if_he_came_across_unfamiliar
* [Only someone who has failed in something they care about acts this way]
    ->educationDetachTry2.what_if_he_came_across_unfamiliar
= what_if_he_came_across_unfamiliar
~ currentKnot = "education"
~ dialogueLabel = "responder"
What do you think would happen if he came across something unfamiliar to him ? Maybe something he hadn't studied yet
* [For people like him, nothing is unfamiliar]
    ->educationDetachTry1.break_all_chains_vs_attached
* [He would probably freeze. He doesn't seem to do well with stuff out of his world]
    ->educationDetachTry1.break_all_chains_vs_attached
* [He would either have to fail until he learns, or his previous knowledge would kick in and adjust in the new field. Either way, he'll keep moving]
    ->educationDetachTry2.do_you_think_failure_is_considered_process
= do_you_think_failure_is_considered_process
~ currentKnot = "education"
~ dialogueLabel = "responder"
Do you think failure is considered progress ?
* [Yes]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "arm"
    ~ atLeastOneChainBrokeEdu = true
    #CAMERA: SET UP: Education Init
    #ANIMATION: Education: Arm
    ->cutscenes
* [No]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint -= stagGrowthVal
    ~ chain = "none"
    #ANIMATION: Career: None
    ->cutscenes
    
=== educationDetachTry3 ===
= how_did_your_actions_back_then
~ currentKnot = "education"
~ dialogueLabel = "responder"
How did your actions back when you were still studying  impact your current situtation?
    * [Everyone kept saying that I was good at it and that I would definitely get a job somewhere but nobody offered me one, other than my family]
        ->educationDetachTry3.is_that_why_you_stay_at_family_business
    * [People keept telling me I was good at other things, followed them and eventually hit a platue ending up getting fired, unable to grow]
        ->educationDetachTry3.is_that_why_you_stay_at_family_business
    * [I wanted to go after it, but my family pressured for stability so I went to neighboring fields ending up burned out ... I had to quit at some point]
        ->educationDetachTry3.is_that_why_you_stay_at_family_business
    * [I followed through, but there aren't many openings for that field, so I kept working seasonal until something is available. Eventually, I didn't have the heart to keep doing those jobs either...]
        ->educationDetachTry3.is_that_why_you_stay_at_family_business
= where_is_your_classmate_now
~ currentKnot = "education"
~ dialogueLabel = "responder"
Where is your classmate now ?
* [Last time I saw him, he graduated from his master's degree]
    ->educationDetachTry3.how_did_your_actions_back_then
* [His Linked in profile says some senior title in the field everyone were saying I was ace at]
    ->educationDetachTry3.how_did_your_actions_back_then
* [He had a lot of support from his family, there was no pressure to get a job immediately, plus they had connectios, maybe he is on vacation]
    ->educationDetachTry3.how_did_your_actions_back_then
= you_spend_most_of_your_time_there_triggered_armchair
~ currentKnot = "education"
~ dialogueLabel = "responder"
You spend most of your time there... It has been triggered in the past in the armchair too
* [I have so many questions about this place]
    ->educationDetachTry3.do_you_like_roses
* [Cool, so it doesn't discriminate]
    ->educationDetachTry3.do_you_like_roses
* [What's beyond the roses ?]
    ->educationCutscenes.try3_cutscene1
= is_that_why_you_stay_at_family_business
~ currentKnot = "education"
~ dialogueLabel = "responder"
Is that why you stay at the family business ?
* [Maybe]
    ->educationDetachTry3.do_you_think_it_will_be_different_if_try_again
* [...]
    ->educationDetachTry3.do_you_think_it_will_be_different_if_try_again
* [No]
    ->educationDetachTry3.do_you_think_it_will_be_different_if_try_again
= do_you_think_it_will_be_different_if_try_again
~ currentKnot = "education"
~ dialogueLabel = "responder"
Do you think things would be different if you tried again now ?
* [No, world is the same]
    ->educationDetachTry1.break_all_chains_vs_attached
* [Times have changed, there is a possibility]
    ->educationDetachTry1.break_all_chains_vs_attached
* [I've learned so much the last couple years, maybe I can handle the outside world now]
    ->educationDetachTry1.break_all_chains_vs_attached
* [I don't think I am up to anymore experiementation]
    ->educationDetachTry1.break_all_chains_vs_attached
= do_you_like_roses
~ currentKnot = "education"
~ dialogueLabel = "responder"
Do you like the roses ?
* [Yes !]
    ->educationCutscenes.try3_cutscene1
* [Not a fan]
    ->educationCutscenes.try3_cutscene1
= beyond_the_roses
~ currentKnot = "education"
~ dialogueLabel = "responder"
Beyond the roses lay...
* [Reality ?]
    ->educationDetachTry3.would_you_bet_on_it
* [My graduation]
    ->educationDetachTry3.would_you_bet_on_it
* [Another room ?]
    ->educationDetachTry3.would_you_bet_on_it
* [A guru, who will congratsulate me reciting wise words on my way out]
    ->educationDetachTry3.would_you_bet_on_it
* [My exit]
    ->educationDetachTry3.would_you_bet_on_it
= would_you_bet_on_it
~ currentKnot = "education"
~ dialogueLabel = "responder"
Would you bet on it ?
* [No, but eventually I will find out]
    ->educationDetachTry3.care_to_go_back_on_education
* [I want to change my answer]
    ->educationDetachTry3.care_to_go_back_on_education
* [I'll let it be a suprise]
    ->educationDetachTry3.care_to_go_back_on_education
* [What else could it be ?]
    ->educationDetachTry3.care_to_go_back_on_education
= care_to_go_back_on_education
Care to go back on education? You seem eager to discuss anything but that ...
* [Things are pretty clear to me, I don't think there is nothing left to explore]
    ->educationDetachTry1.break_all_chains_vs_attached
* [Ok, back to education]
    ->educationDetachTry3.where_is_your_classmate_now
* [It was good while it lasted]
    ->educationDetachTry3.where_is_your_classmate_now