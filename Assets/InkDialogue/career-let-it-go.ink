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
    * [It's time to let this job go]
    ~ stagGrowthVal = 0.5
    ~ currentTimelinePoint += stagGrowthVal
    ~ chain = "all"
    ~ careerActive = false
    ~ allChainBrokenCar = true
    #CAMERA: SET UP: Career Init
    #ANIMATION: Career: All
    ->cutscenes
    * [I can't disappoint my family]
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