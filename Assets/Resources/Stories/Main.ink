INCLUDE Externals.ink

~ ChangeScene("Blank")
~ ChangeScene("Title")

Chapter 1 Day 1\\n<>
The Long Awaited Whistle

~ ChangeScene("Subtitle")
~ PlayAudio("narrator_1.1b_its_been_years")

It’s been years since the civil war ended, but Alaska’s scars linger along with the rest of America. For us, cities and villages lie half-buried under heavy snow, their chimneys cold, while a new capital stands revitalized, a distant beacon of order. A new railroad snakes through the wild to reconnect the isolated and rebuild the broken. At first glance, these trains might seem a relic of the past, but are in fact our present. However remnants of the older world persist: fragments of high-speed rails, social media echoes, and sports magazines depicting large crowds gathering to see their favorite athletes. The days of bustling malls and divisive politics are gone, replaced by a fragile unity born of necessity. #title=Year 2050
~ StopAudio("narrator_1.1b_its_been_years")

~ PlayAudio("narrator_1.2b_were_all_under")
“We’re all under one sky, no matter the noise below. A sound from the sky might remind us we’re not as divided as we think.” -Olga Orlov
~ StopAudio("narrator_1.2b_were_all_under")

~ ChangeScene("Blank")
~ FadeBackground("villagers_color", 7, false)
~ LoopAudio("dragonwind")
~ SetAudioVolume("dragonwind", 1)
~ Delay(7)
~ ChangeScene("Dialog")
~ PlayAudio("narrator_1.3b_an_arctic_village")
An arctic village clings to life like a dying ember, its snow-choked homes casting no smoke. The sky hangs dull gray, swallowing shadows. Thin figures stand in the drifts, bundled in layers piled high against the artic cold, their breath clouding in the biting air.
~ StopAudio("narrator_1.3b_an_arctic_village")

~ PlayAudio("narrator_1.4b_a_mournful_wind")
A mournful wind cuts through the silence, broken only by occasional distant chatter.
~ StopAudio("narrator_1.4b_a_mournful_wind")
~ FadeAudioVolume("dragonwind", 0.2, 2)
~ Delay(3)

When are they coming? #speaker=Sara #center_portraits=sara_half #voice=day_1_sara_1.1_when_are_they_coming #subtext=Looking down, wringing her hands. Her voice trembles, eyes scanning the white horizon.

Are they really coming? #speaker=Tim #center_portraits=tim_sick_half #voice=day_1_tim_1.1_are_they_really_coming #subtext=Shivering, clutching a thin blanket, tugging at two nearby adults. His lips are chapped from the cold.

Don't worry, Tim, I'm sure they'll come. #speaker=Frank #center_portraits=frank_half #voice=day_1_frank_1.1_don't_worry_tim #subtext=Kneeling, forcing a smile, though his eyes betray doubt. His hand rests on Tim’s head.

Hmph. The capital starts the mess, then takes its sweet time fixing it. Bet they’ve forgotten us. #speaker=Bobby #center_portraits=bobby_half #voice=day_1_bobby_1.1_the_capital_start_the_mess #subtext=Arms crossed, staring at the ground, voice flat and resigned.

We're out of supplies and options. All we can do is stay optimistic and wait. #speaker=Mara #center_portraits=mara_half #voice=day_1_mara_1.1_we're_out_of_supplies #subtext=Hunched slightly, shivering to generate any warmth possible.

It's this damn war's fault! We didn’t ask for it, yet we’re the ones suffering. One idiot glares at another, and next thing you know, we’re all buried in snow. #speaker=Bobby #center_portraits=bobby_half #voice=day_1_bobby_1.2_it's_this_damn_war's_fault #subtext=Snapping, fists clenched.

His words echo briefly, then fade into the drifts.

I'm cold… and hungry… #speaker=Tim #center_portraits=tim_sick_half #voice=day_1_tim_1.2_i'm_cold_and_hungry #subtext=Huddling closer to Sara, his small voice lost in the wind.

Everyone! Let’s gather and pray for a new life, for the seasons to turn again, for a sign from above to carry us forward! #speaker=Arthur #center_portraits=arthur_half #voice=day_1_arthur_1.1_everyone_ let's_ gather #subtext=Standing tall, voice booming despite his frail frame.

He raises his hands, inviting the villagers closer. Villagers shuffle closer, forming a rough circle. Hands clasp, lips move silently as snow dances around them.

~ FadeAudioVolume("dragonwind", 1, 3)

The wind howls louder, drowning murmurs. Then… silence... A deafening void swallows the village.

~ FadeAudioVolume("dragonwind", 0.2, 2)
~ Delay(3)

My friends, my family, set aside your burdens for a moment. I know we're tired and scared. The days are long, and help feels far. But we are not alone, not now, not ever. The Lord is with us, calling us to stand together. Will you pray with me? #speaker=Arthur #center_portraits=arthur_half #voice=day_1_arthur_1.2_my_friend_my_family #subtext=Looking over the crowd with warm, steady eyes.

Villagers nod, some clasping hands, others bowing heads. Arthur raises his chin, signaling the start of the prayer.

Heavenly Father, in this hour of trial, we turn to You, our rock and refuge. Grant us strength to endure, courage to face our fears, and faith to trust Your plan. Surround us with Your love, unite us in hope, and guide us through this storm. May Your peace fill our hearts as we await Your deliverance. Amen. #speaker=Arthur #center_portraits=arthur_half #voice=day_1_arthur_1.3_heavenly_father

~ ChangeScene("Blank")
~ StopAudio("dragonwind")
~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0,)
~ FadeAudioVolume("cold_strong_wind", 1, 2)
~ FadeBackground("snowy_village_color", 3, false)
~ Delay(4)
~ ChangeScene("Dialog")

The prayer fades, buried in silence. A cold gust sweeps through, as if the sky itself presses down on the world.

~ ChangeScene("Blank")
~ FadeAudioVolume("cold_strong_wind", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("cold_strong_wind")
~ PlayAudio("amazing_grace")
~ Delay(94)
~ ChangeScene("Dialog")

The trumpet's melody, pure and resonant, rolls across the sky like a beacon, rising and falling with haunting clarity

It's not the train's rumble that reaches the village first, but this sacred tune, amplified through the trumpet spreading the clouds, carrying hope on every note.

Villagers stir, faces lifting, eyes widening as the music grows vibrant, each tune a promise of rescue, a sound from the sky.

~ ChangeScene("Blank")
~ Delay(5)
~ FadeBackground("cover_train_tender_color", 7, false)
~ LoopAudio("steam_train_with_whistle")
~ Delay(3)
~ ChangeScene("Dialog")

A pinprick of light flickers along the tracks, the train’s headlamp cutting through the mist. The low, rhythmic chug of the steam engine creeps in, a soft pulse growing into a deep roar that vibrates through the frozen earth, harmonizing with the trumpet’s flair.

The train emerges from the fog, its dark silhouette massive against the white expanse, steam billowing in silvery plumes that catch the weak sunlight. Villagers clutch one another, some weeping, others smiling, their fear thawing in the moment’s warmth. The ground trembles as the iron beast closes the distance, its promise of salvation deafening and radiant with hope.

~ FadeAudioVolume("steam_train_with_whistle", 0, 5)
~ FadeBackground("black", 5, false)
~ ChangeScene("Blank")
~ Delay(5)
~ ChangeScene("Title")

Chapter 1 Day 1\\n<>
Arrival of Trumpeter

~ ChangeScene("Blank")
~ FadeBackground("cover_train_tender_color", 8, false)
~ PlayAudio("steam_train_stopping")
~ Delay(10)
~ ChangeScene("Dialog")

The train cuts through snowdrifts, slowing but still thundering, its engine shaking the village. It halts with a screech of rails, steam hissing as the passenger car door slides open.

~ ChangeScene("Blank")
~ FadeBackground("snowy_village_color", 3, false)
~ Delay(3)
~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0.3)
~ ChangeScene("Dialog")
~ Delay(3)

I’m sorry for the delay, please worry no more. I am please to introduce, and welcome you aboard her greatness, Engine 557.  Let us travel together, toward home. #speaker=Heidi #center_portraits=heidi_half #voice=day_1_heidi_1.1_i'm_sorry_for_the_delay #subtext=Standing firm, coat crisp, expression calm but eyes warm. A trumpet neatly strap to her coat.

Her voice is steady, kind, but measured, cutting through the winter silence.

~ PlayAudio("normal_door_open")

The passenger car door flings open, revealing three crew members. Two more trot down from the locomotive to meet the new guests.

~ PlayAudioWithDuration("running_fast_snow", 3)

Tim and Sara dash toward Heidi, their faces bright with renewed energy.

I'm so glad you came. We feared help wouldn’t arrive. #speaker=Arthur #left_portraits=heidi_half #right_portraits=arthur_half #voice=day_1_arthur_1.4_I'm_so_glad_you_came #subtext=Walking up to Heidi, relieved.

I apologize again for the delay. It takes longer than we’d like to complete mission briefings and secure supplies for such a journey. We’d prefer to depart at a moment’s notice, but that’s rarely possible. #speaker=Heidi #left_portraits=heidi_half #right_portraits=arthur_half #voice=day_1_heidi_1.2_i_apologize_again #subtext= 

~ PlayAudio("snowy_footstep")
You took your damn time, as far as I’m concerned. #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_bobby_1.3_you_took_your_damn_time #subtext=Approaching grumpily.

My sincerest apology once more. Protocol caused some delay. We— #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_heidi_1.3_my_sincerest_apology #subtext=Apologetic.

Why didn’t you just wait until Sunday to come. At least on Sunday you would have had an excuse to take your damn sweet time. #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_bobby_1.4_why_didn't_you_just_wait_sunday #subtext=Annoyed.

Sigh*, Your opinion has been noted sir. Next time, we’ll make sure we arrive Sunday. If you want, you can wait while everyone else board, and we’ll come back Sunday. Perhaps even add a cherry on top of your Sunday when we arrive. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_heidi_1.4_sigh_your_opinion #subtext=With dry humor, unfazed.

You! #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_bobby_1.5_you! #subtext=Red-faced with anger.

Heidi meets his glare with a calm, emotionless stare, unbefitting an experienced conductor meant to lead. #left_portraits=heidi_half #right_portraits=bobby_half

You think you’re tough, don’t you? Coming from your cozy capital with everything you need. You wouldn’t understand enduring the aftermath of your mess. #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_bobby_1.6_you_think_you're_tough #subtext=Fuming.

You’re right, sir. I don’t understand your struggles. Which is why I’m glad I’m not you. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_heidi_1.5_you're_right_sir #subtext=Snarky but measured.

You! #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_1_bobby_1.7_you!2 #subtext=

Heidi’s crew watches, worried by her dry retort, a trait well-known in the capital but rarely called out. She seems oblivious to its effect. #left_portraits=heidi_half #right_portraits=bobby_half

Come on, Bobby, focus. This isn’t the time. I’m sorry about him. Bobby’s rough around the edges, but he’s trustworthy and cares deeply. We’ve been friends for years, his heart doesn’t match his gruffness. My name is Frank by the way. #speaker=Frank #left_portraits=heidi_half #right_portraits=bobby_half,frank_half #voice=day_1_frank_1.2_come_on_bobby_focus #subtext=Grabbing Bobby to calm him,To Heidi, with a sincere look.

Thank you, Mr. Frank. I understand more clearly now, Bobby’s like a polar bear, tough outside, soft inside. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half,frank_half #voice=day_1_heidi_1.6_thank_you_mr_frank #subtext=Nodding, understanding.

Uh… #speaker=Frank #left_portraits=heidi_half #right_portraits=bobby_half,frank_half #voice=day_1_frank_1.3_uh

What the- #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half,frank_half #voice=day_1_bobby_1.8_what_the

Can we stop bickering and get on board? Focus on helping everyone settle instead of arguing and bothering people trying to help us Bobby. #speaker=Mara #left_portraits=heidi_half #right_portraits=mara_half #voice=day_1_mara_1.2_can_we_stop_bickering #subtext=Exasperated

Bobby, our situation is what it is. The entire capital isn’t feasting while we suffer, I’m sure they’re doing what they can. #speaker=Arthur #left_portraits=heidi_half #right_portraits=arthur_half #voice=day_1_arthur_1.5_bobby_our_situation #subtext=To Bobby, de-escalating

Thank you for understanding sir. Only a few of us are dining on caviar, the rest are working until our shift is up. #speaker=Heidi #left_portraits=heidi_half #right_portraits=arthur #voice=day_1_heidi_1.7_thank_you_for_understanding #subtext=Nodding gently

Her crew stiffen at the comment, amazed at her inability to read the room. #left_portraits=heidi_half #right_portraits=arthur

~ PlayAudio("snowy_footstep")

Bobby, infuriated, steps close to Heidi, their faces inches apart. She stands her ground, expressionless. #left_portraits=heidi_half #center_portraits=bobby_half

~ PlayAudio("snowy_footstep")

Cooper takes a few steps to stand closer to his captain, wary of tempers flaring. He knows Heidi’s bluntness can spark misunderstandings, few truly understand her. #left_portraits=cooper_half,heidi_half #center_portraits=bobby_half

Come on, Bobby, let’s board. I’ll treat you to king crab and salmon when we get there. #speaker=Frank #left_portraits=cooper_half,heidi_half #center_portraits=bobby_half,frank_half #voice=day_1_frank_1.4_come_on_bobby_lets_board #subtext=Pushing Bobby gently.

He nudges Bobby harder to keep him moving. #left_portraits=cooper_half,heidi_half #center_portraits=frank_half

~ PlayAudio("metal_door")

As villagers board, the heavy door slides shut with a tight slam, shielding the warmth inside from the frigid air.

~ StopAudio("cold_strong_wind")
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("soothing_train_moving")
~ FadeBackground("passenger_depot", 3, false)
~ Delay(4)
~ FadeAudioVolume("soothing_train_moving", 0.3, 3)
~ ChangeScene("Dialog")
~ Delay(4)

Captain, with nearly 20 villagers, we can keep them in one passenger car for warmth. Everyone’s disheveled but stable, no one’s sick yet. With about 70 feet worth of space, we’ve got plenty of room. If you want, we can also split them up for even more room to further avoid the chance of disease spreading. #speaker=Olivia #right_portraits=olivia_half #voice=day_1_olivia_1.1_captain_with_20_villager #subtext=Reporting to Heidi.

Let’s keep them together. Body heat will help, and we’ll save on coal. With the long journey and unpredictable weather, the steam line could freeze if we push too hard. Plus, there’s something you’re overlooking. #speaker=Heidi #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_heidi_1.8_let's_keep_them_together #subtext=

Overlooking? Hmm… #speaker=Olivia #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_olivia_1.2_overlooking_hmm #subtext=Bewildered.

Here’s a hint: we’re all human in the end. #speaker=Heidi #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_heidi_1.9_here's_a_hint #subtext=

Oh! Even if we split them up, we could spread illness ourselves moving between cars. I was so focused on the villagers health, for a slight moment I forgot we’re not immune ourselves, my apology. #speaker=Olivia #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_olivia_1.3_oh_even_if_we_split_up #subtext=Connecting the dots.

Your instincts were sharp, but keeping everyone together would be better for our situation. We can use the second car for emergencies later if sickness becomes rampant. As for now, it will reduce our movement and need to communicate between the two cars. #speaker=Heidi #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_heidi_1.10_your_instincts_were_sharp #subtext=

You’re right, Captain. We need to conserve our energy for what’s ahead. #speaker=Olivia #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_olivia_1.4_you're_right_captain #subtext=

Conserve energy? I was thinking more along the lines of being just too lazy to walk between cars. Maybe we can ask HQ to install a moving walkway next time. Or jetpacks, in case we’re stranded, then we can fly home. #speaker=Heidi #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_heidi_1.11_conserve_energy #subtext=Dryly. Daydreaming.

Captain… #speaker=Olivia #left_portraits=heidi_half #right_portraits=olivia_half #voice=day_1_olivia_1.4.1_captain... #subtext=Dumbfounded.

Captain, I checked on everyone. Most feel stable. Should we read the infection safety rubric right now? #speaker=Farin #left_portraits=heidi_half #right_portraits=olivia_half,farin_half #voice=day_1_farin_1.1_captain_i_checked_on_everyone #subtext=Approaching Heidi.

Let’s wait until tomorrow. They’re exhausted, more information now would overwhelm them. Time it for lunch, so they can eat and listen. It’ll be like watching a dull channel you’re too lazy to change. #speaker=Heidi #left_portraits=heidi_half #right_portraits=olivia_half,farin_half #voice=day_1_heidi_1.12_let's_wait_until_tomorrow #subtext=

Ehhh… Captain, that’s not very encouraging, Captain… #speaker=Olivia #left_portraits=heidi_half #right_portraits=olivia_half,farin_half #voice=day_1_olivia_1.5_ehh_captain_thats_not_very #subtext=

It’s fine, Olivia. They’ll have three lovely ladies presenting. Studies show that beauty distracts from a poorly told story. We should use this evolutionary advantage given to us. #speaker=Heidi #left_portraits=heidi_half #right_portraits=olivia_half,farin_half #voice=day_1_heidi_1.13_it's_fine_olivia

Farin tried her hardest to suppress a smile. #left_portraits=heidi_half #right_portraits=olivia_half,farin_half

Olivia looks even more dumbfounded. #left_portraits=heidi_half #right_portraits=olivia_half,farin_half

~ PlayAudio("sara_tim_footstep")

Sara and Tim dash to Heidi, excitement lighting their faces.

Ma’am, will you play the trumpet again? Can we try it too? #speaker=Tim #left_portraits=heidi_half #right_portraits=sara_half,tim_half #voice=day_1_tim_1.3_ma'am_will_you #subtext=

I’ll play soon, when we leave the village. You can listen, but you’ll have to wait until a bit later once everyone is settled in, to try it yourselves, and only if you’re on your best behavior. Can you do that? #speaker=Heidi #left_portraits=heidi_half #right_portraits=sara_half,tim_half #voice=day_1_heidi_1.14_i'll_play_soon #subtext=

Yes! #speaker=Sara & Tim #left_portraits=heidi_half #right_portraits=sara_half,tim_half #voice=day_1_sara_1.0_yes #subtext=Nodding eagerly.

Good, help Olivia and Farin here get everyone settled. The faster we’re ready, the sooner I’ll play. #speaker=Heidi #left_portraits=heidi_half #right_portraits=sara_half,tim_half #voice=day_1_heidi_1.15_good_help_olivia_and_farin #subtext=

~ PlayAudio("sara_tim_footstep")

Sara and Tim exchange glances, then dash to Olivia and Farin, insisting on helping.

~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("chatter")

Loud chatter continues alongside the train engine as people settle in. Some sit closely, others farther apart. But everyone seemed happy to be in a warmer place.

Minutes later, Olivia approaches Heidi, Sara and Tim holding her hands.

~ ChangeScene("Blank")
~ FadeAudioVolume("chatter", 0, 3)
~ StopAudio("chatter")
~ LoopAudio("soothing_train_moving")
~ SetAudioVolume("soothing_train_moving", 0.3)
~ FadeBackground("passenger_depot", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Okay, you two, tell the Captain what you did. #speaker=Olivia #right_portraits=olivia_half #voice=day_1_olivia_1.6_okay_you_two #subtext=Looking at the kids

We got everyone seated and comfortable! #speaker=Tim #left_portraits=heidi_half #right_portraits=tim_half,sara_half #voice=day_1_tim_1.4_we_got_everyone_seated #subtext=Waving excitedly

Well done, you two. Your skills are noted, I’ll count on you again. #speaker=Heidi #left_portraits=heidi_half #right_portraits=tim_half,sara_half #voice=day_1_heidi_1.16_well_done_you_two #subtext=

She salutes them, and they salute back, grinning. #left_portraits=heidi_half #right_portraits=tim_half,sara_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)

~ ChangeScene("Comic")
Heidi grabs her trumpet, strapped to her chest. She heads to the last car, where all the supplies are, a large metal door awaits. #image=ch1_pg1 #duration=15

~ PlayAudio("metal_door_creaking")
~ Delay(3)

The handle is ice-cold, the door creaking as if untouched for centuries.

~ LoopAudio("cold_strong_wind")

A strong wind rushes in. Outside, a giant steel megaphone looms on the platform, ready to amplify her signal.

~ FadeAudioVolume("cold_strong_wind", 0.3, 3)
~ FadeBackground("black", 0, false)
~ ChangeScene("Blank")
~ ChangeScene("Dialog")

Hopefully it won’t take more than a week. May the other trains join us as well. #speaker=Heidi #voice=day_1_heidi_1.17_hopefully_it_won't_take

Heidi positions herself before the megaphone, aligning her trumpet. She plays a tune, soaring through the sky, signaling the train’s current status.

~ StopAudio("cold_strong_wind")
~ StopAudio("soothing_train_moving")
~ PlayAudio("march_on")
~ ChangeScene("Blank")
~ PanBackground("ch1_pg2_color", 158, false)
~ Delay(158)

~ FadeBackground("black", 3, false)
~ Delay(3)
~ PlayAudio("steam_train_full_moving")
~ FadeBackground("cover_train_tender_color", 5, false)
~ Delay(5)

~ ChangeScene("Dialog")
The song ends, the engine roars to life, the train rolls on its course to the capital.

// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1
// End of Chapter 1

~ ChangeScene("Title")

Chapter 2 Day 2\\n<>
Whisper In The Snow

~ ChangeScene("Blank")
~ FadeBackground("black", 1, false)
~ LoopAudio("soothing_train_moving")
~ LoopAudio("chatter")
~ ChangeScene("Dialog")

The main car hums with chatters, bathed in pale morning light filtering through frosted windows. Villagers huddle under mismatched blankets, their bags strewn about, some sipping water from shared canteens. The air smells faintly of coal and damp wool. The crew stands at the front, Heidi at the center, her coat crisp, trumpet hugged against her chest. Outside, snow pelts the windows, and the train’s steady chug pulses against the howling wind.

The train continues to cut through the Alaskan morning, a fragile sanctuary against the tundra. Strangers pack the main car, their body heat a shield against the frozen void outside. Relief from the rescue lingers, but questions loom. Will the capital feel like home? The crew’s authority, untested but vital, holds the group together as the train hums and people quietly await Heidi’s speech.

~ ChangeScene("Blank")
~ FadeAudioVolume("chatter", 0, 3)
~ Delay(3)
~ StopAudio("chatter")
~ FadeAudioVolume("soothing_train_moving", 0.3, 2)
~ FadeBackground("passenger_depot", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Everyone, please, settle down. Captain Heidi has important updates for us. #speaker=Olivia #left_portraits=olivia_half #voice=day_2_olivia_2.1_everyone_please_settle_down #subtext=Moving through the crowd, her smile reassuring but firm.

Let’s keep it quiet, folks. This is for all of us. #speaker=Farin #right_portraits=farin_half #voice=day_2_farin_2.1_let's_keep_it_quiet_folks #subtext=Gesturing for quiet, her voice soft but clear, eyes scanning the car.

Farin nods to Olivia, their coordination clear as murmurs fade, replaced by creaking seats and the train’s rhythm.

Good morning, everyone. I know yesterday was tough, exhausting and maybe a bit scary for us all, myself included. Today, we’re setting a routine to carry us to Fairbanks. This train isn’t just transportation; it’s our shared home for the journey. We’ll move at about ten miles per hour, taking roughly ten to fourteen days, assuming smooth conditions. If problems arise, we’ll face them as one family. First, let me introduce my crew, then I’ll outline hygiene protocols to keep us healthy. #speaker=Heidi #left_portraits=heidi_half #voice=day_2_heidi_2.1_good_morning_everyone #subtext=Standing tall, hands clasped, voice clear with a hint of warmth.

Villagers lean forward, curious.

Hi, everyone. I’m Samson, the locomotive engineer. I steer the train and keep the firebox running with my brother Owen to keep us moving. Sorry for the snow, I was clearing the tracks. #speaker=Samson #center_portraits=samson_half #voice=day_2_samson_2.1_hi_everyone_i'm_samson #subtext=Nodding, brushing snow from his coat.

Cheers, everyone. Like Samson said, I help with the firebox and drive the train as well. We swap when one of us gets tired to keep things smooth. #speaker=Owen #center_portraits=owen_half #voice=day_2_owen_2.1_cheers_everyone #subtext=Waving, relaxed but formal.

I’m Olivia, general crew member and your medic. Need anything? Don’t be shy, I’m your go-to. #speaker=Olivia #center_portraits=olivia_half #voice=day_2_olivia_2.2_i'm_olivia #subtext=Hands in pockets, grinning widely.

I’m Farin, also a general crew. I’m the nicer one compared to Olivia, so introverts, come to me. #speaker=Farin #center_portraits=farin_half #voice=day_2_farin_2.2_i'm_farin_also_a_general_crew #subtext=One hand in pocket, stance firm, a playful smirk.

Her tease draws a chuckle from the crowd.

Excuse me? Nicer? Since when? Don’t believe her, folks! #speaker=Olivia #left_portraits=olivia_half #right_portraits=farin_half #voice=day_2_olivia_2.3_excuse_me_nicer #subtext=Feigning offense.

No lies here. I can prove it. Captain, between me and Olivia, who’s kinder, smarter, and more beautiful? #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_2_farin_2.3_no_lies_here #subtext=Grinning wider.

Yeah, Captain, tell us who’s all that and then some. #speaker=Olivia #left_portraits=olivia_half #right_portraits=farin_half #voice=day_2_olivia_2.4_yeah_captain_tell_us #subtext=Crossing her arms.

Hmm… If I was put in the running lineup then both of you would surely lose, however considering I wasn’t an option in the question. Then… the kindest, smartest, most beautiful, with the soul of a white dove and a hunger to inspire, is Farin. #speaker=Heidi #center_portraits=heidi_half #voice=day_2_heidi_2.2_hmm_if_i_was_put_in_the_running #subtext=Expressionless, closing her eyes briefly.

How? I’ve been with you longer, Captain! I’m never rude. This is blasphemy! #speaker=Olivia #center_portraits=olivia_half #voice=day_2_olivia_2.5_how_i've_been_with_you_longer #subtext=In disbelief.

It’s simple. Once, I asked Farin for help with something. I asked you first, Olivia, but you declined, so Farin edges you out, just slightly. #speaker=Heidi #center_portraits=heidi_half #voice=day_2_heidi_2.3_it's_simple #subtext=Calmly.

That’s right! I remember that task. Only your most loyal pupil could handle it. #speaker=Farin #center_portraits=farin_half #voice=day_2_farin_2.4_that's_right_i_remember #subtext=Nodding enthusiastically.

Wait, what task? When? I don’t recall anything! #speaker=Olivia #center_portraits=olivia_half #voice=day_2_olivia_2.6_wait_what_task #subtext=Stunned, searching her memory.

Cooper, it’s your turn to introduce yourself. #speaker=Heidi #center_portraits=heidi_half #voice=day_2_heidi_2.4_cooper_its_your_turn #subtext=

Olivia stares intensely at Cooper. #center_portraits=olivia_half

... #center_portraits=cooper_half

Uh, hello, everyone. I’m Cooper, in charge of supplies and rations. I’ll ensure we have what we need for the journey. Let me know how I can help. #speaker=Cooper #center_portraits=cooper_half #voice=day_2_cooper_2.1_uh_hello_everyone #subtext=Hesitating, wary of Olivia’s glare, colder than an Alaskan winter.

Now that you’ve met the crew, let’s hear from some villagers. If this train is our shared home, we should learn more about each other. #speaker=Heidi #left_portraits=heidi_half #voice=day_2_heidi_2.5_now_that_you've_met_the_crew #subtext=

I’m Arthur, a retired pastor from our village. Folks call me the village elder, probably a jab at my age, haha. Since I know everyone, I’ll start the introductions. Mara, why don’t you go next? #speaker=Arthur #center_portraits=arthur_half #voice=day_2_arthur_2.1_I'm_Arthur #subtext=Standing, voice warm and steady.

I’m Mara. My husband, William, fought in the war. I don’t know if he’s alive, but I’m hopeful. I’m heading to the capital to find out. Even if he’s gone, I’m grateful for everyone involved in the rebuilding, regardless of our difference. #speaker=Mara #center_portraits=mara_half #voice=day_2_mara_2.1_i'm_mara #subtext=Standing, hands clasped. Her voice wavers but holds steady.

Your husband is alive, Ms. Mara. William Harris, right? The capital gave us a list of villagers’ loved ones who served. Most from your village weren’t on the frontlines, but William was, but he’s safe. #speaker=Heidi #center_portraits=mara_half #voice=day_2_heidi_2.6_your_husband_is_alive #subtext=

That’s him! Thank God he’s okay! #speaker=Mara #center_portraits=mara_half #voice=day_2_mara_2.2_that's_him #subtext=Overjoyed, tears welling.

What great news, Mara! I knew God was watching over him. #speaker=Arthur #center_portraits=,mara_half,arthur #voice=day_2_arthur_2.2_what_great_news #subtext=Hugging Mara.

I don’t buy it. The capital started the war, then acts like they care. #speaker=Bobby #right_portraits=bobby_half #voice=day_2_bobby_2.1_I_don't_buy_it #subtext=Arms crossed, grumbling.

Hi, I’m Frank, a former fisherman. First, sorry about Bobby, he’s a good guy, just soured by the war. We’ve been friends forever, so trust me, he’s caring and dependable under that rough exterior. #speaker=Frank #right_portraits=bobby_half,frank_half #voice=day_2_frank_2.1_hi_i'm_frank #subtext=Standing, faking a cough to diffuse tension.

Hmph. We don’t need to trust these young rascals barking orders. Looking at who they sent, a bunch of kids. Their captain barely look old enough to afford a mortgage. #speaker=Bobby #right_portraits=bobby_half,frank_half #voice=day_2_bobby_2.2_Hmph,_we_don't_need #subtext=Scowling.

I get your anger, Mr. Bobby. But flirting at a time like this? Calling me a young rascal. I’m nearly thirty. Your compliments make me blush. However, it’s hard to lead a crew with such high expectations of beauty. I’m not sure if I can hold up to such a standard in our current situation. Sorry, but I’ll have to reject your advances. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half,frank_half #voice=day_2_heidi_2.7_i_get_your_anger_mr_bobby #subtext=Teasing, sarcastic.

Frank rests a hand on Bobby’s shoulder, calming him as the car chuckles, the mood lightening. Villagers continue introducing themselves, weaving the train’s unity tighter.

~ ChangeScene("Comic")
Thank you all, especially Mr. Bobby, whose bold words made my heart flutter. Now, let’s cover hygiene protocols to keep us healthy on this journey to Fairbanks. These guidelines will help keep as many of us from becoming sick as possible. First, something that is very basic and feasible for everyone, but highly important: when coughing, please cover up your cough. In such a tight space, we can easily spread germs and fever to one another. We will be controlling ventilation by having a window or two, only slightly open to deal with stale air. With that said, I would like to designate some hygiene leader from the villager side. My crew and I won’t be able to detect everything, so having some early detection would help us out immensely. Mara, if possible I would like to assign that role to you. You didn’t seem to mind sharing your story, so I trust you’re comfortable talking with everyone. #image=ch2_pg1_safety_color #duration=160 #speaker=Heidi #center_portraits=heidi_half #voice=day_2_heidi_2.8_thank_you_all_especially #subtext=

Me? That seems like a very important role, I’ve got no experience. What if I miss something? #speaker=Mara #voice=day_2_mara_2.3_me_that_seems_like #subtext=Nervous, wringing her hands.

Captain, if I may, Mara is very capable, but it is a big task. Let me help her. Two sets of eyes are better, and I’ve seen my share of winters. #speaker=Arthur #voice=day_2_arthur_2.3_captain_if_I_may #subtext=

Mara, would Arthur help make you more comfortable in taking on the role? You don’t need to have any advanced medical knowledge. Nor do you need to worry about catching everything. We only need someone whom the villagers can talk to and feel like they are heard. My crew can get busy sometimes so they might not have the time to listen to each villager. This is more of a communication role and less of a medical role. #speaker=Heidi #voice=day_2_heidi_2.9_mara_would_arthur_help #subtext=

If it’s about listening, I can do that. #speaker=Mara #voice=day_2_mara_2.4_if_it's_about_listening #subtext=Exhaling, relieved.

Great, Mara and Arthur will handle hygiene with my crew. If you feel off, report to them or us. Next, supplies: we have enough rations for the trip, but we must pace ourselves to outlast the weather. You might feel slight hunger if we need to conserve depending on our situation. Our rations prioritize nutrition over fullness. You will be fed a full, warm meal once we reach Fairbanks. Frank, can you work with Cooper on supply distribution, it will help us double our speed in providing service to everyone onboard. #speaker=Heidi #voice=day_2_heidi_2.10_great_mara_and_arthur #subtext=

Happy to help, Captain. I’ll ensure everyone gets their share. #speaker=Frank #voice=day_2_frank_2.2_happy_to_help_captain #subtext=Nodding confidently.

His steady voice earns approving murmurs.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ ChangeScene("Dialog")

Please note that only Frank and my crew can enter the supply car to reduce contamination risks. These rules; cover coughs, report symptoms, ration carefully, are simple but essential. If we stick to them, we’ll be in tip top shape for the long journey ahead. #speaker=Heidi #left_portraits=heidi_half #voice=day_2_heidi_2.11_please_note_that_only #subtext=

What about me? You’re handing out jobs like candy, and I get nothing? #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_2_bobby_2.3_what_about_me #subtext=Feeling left out.

Don’t worry, Mr. Bobby, you’re our secret weapon. That fire of yours will keep us warm when the cold bites. Plus, your shouting’s better than any alarm clock. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_2_heidi_2.12_don't_worry_mr_bobby #subtext=Playful.

The car erupts in soft laughter. Bobby remains seated, flustered. #left_portraits=heidi_half #right_portraits=bobby_half

Real funny, Captain. #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_2_bobby_2.4_real_funny_captain #subtext=

Is Mr. Bobby really going to keep us warm? #speaker=Tim #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_2_tim_2.1_is_mr_bobby_really #subtext=Pulling at Mara’s sleeve.

His innocent comment is loud enough to draw a few chuckles nearby. #left_portraits=heidi_half #right_portraits=bobby_half

Maybe! But we’ll keep each other warm too, okay? #speaker=Mara #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_2_mara_2.5_maybe #subtext=

Mara sits with two women her age, their faces weary but kind. Sara kneels nearby, clutching a blanket. Tim huddles close, whispering.

Sara, does this train go really fast? #speaker=tim_half #left_portraits=tim_half #voice=day_2_tim_2.2_sara_does_this_train #subtext=Curious, tugging at Sara's sleeve

Super fast and it's super strong! We will be there in no time! #speaker=Sara #left_portraits=tim_half,sara_half #voice=day_2_sara_2.1_super_fast #subtext=Her optimism shines, despite her chapped lips

Sara, Tim, help me fold these blankets. Every neat corner keeps someone warm, this train’s our home for now. #speaker=Mara #left_portraits=tim_half,sara_half #right_portraits=mara_half #voice=day_2_mara_2.6_sara_tim_help_me #subtext=Gentle, holding a blanket. Her voice is soft, her eyes kind as she guides them.

Really? I’m helping make a home? #speaker=Sara #left_portraits=tim_half,sara_half #right_portraits=mara_half #voice=day_2_sara_2.2_really_i'm_helping #subtext=Smiling widely, folding precisely.

You are, Sara. Small tasks matter. You too, Tim. #speaker=Mara #left_portraits=tim_half,sara_half #right_portraits=mara_half #voice=day_2_mara_2.7_you_ara_sara #subtext=

She nods to nearby women, forming a quiet bond.

Thank you everyone for giving me your time. Let us start this day right. These routines, hygiene, rations, teamwork, are our backbone. Stick to them, and we’ll reach Fairbanks soon enough. #speaker=Heidi #center_portraits=heidi_half #voice=day_2_heidi_2.13_thank_you_everyone #subtext=

Villagers settle into their spots, whispering about their roles. Mara and Arthur confer quietly, Frank begins his training with Cooper. The crew disperses, Heidi nodding to Samson and Owen who rush back to the locomotive. The train chugs on, snow blurring outside.

Heidi steps to the rear car’s platform, gripping her ice-cold trumpet. She plays her trumpet once more, its clear notes soaring through the megaphone, signaling their position to distant trains. The melody fades into the train’s rhythm, a soft hum of voices rising as routine takes root.

~ StopAudio("soothing_train_moving")
~ ChangeScene ("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ PlayAudio("march_on")
~ PanBackground("heidi_ch2_trumpet", 180, false)
~ Delay(162)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Moments later, a faint, brassy call pierces the snowy air, echoing from the horizon. Another trumpet, its notes sharp and deliberate, answers back. A different melody, one Heidi recognizes as another crew from another route. The sound carries a faint worry but nothing too worrisome. Heidi’s shoulders ease slightly, the distant reply a reminder that they’re not alone in this frozen expanse. The villagers pause, listening as the notes linger, binding their scattered trains in a fragile web of hope and coordination.

// End of Chapter 2
// End of Chapter 2
// End of Chapter 2
// End of Chapter 2
// End of Chapter 2
// End of Chapter 2
// End of Chapter 2
// End of Chapter 2
// End of Chapter 2
// End of Chapter 2

~ ChangeScene("Title")

Chapter 3 Day 3\\n<>
Part 1: The Weight of Routine

~ ChangeScene("Blank")
~ FadeBackground("supply_car_resize_1920", 5, false)
~ LoopAudio("soothing_train_moving")
~ Delay(4)
~ ChangeScene("Dialog")

Supply Car - Mid-Morning: The supply car is cluttered with crates and sacks, dimly lit by a few bulbs. Labeled shelves line the walls, heavy with inventory. The train’s muffled chug blends with the cold seeping through the walls, the air sharp with the scent of canned goods and frost.

Three days into the journey, the train’s rhythm settles like falling snow, steady, unrelenting. In the supply car, Frank steps into his new role, the weight of responsibility heavier than the crates around him.

~ SetAudioVolume("soothing_train_moving", 0.3)
~ PlayAudio("arranging_supply_edit")

Alright, Frank, this is the heart of it. Food, water, medical supplies, everything’s here. Our job’s simple: count, track, then hand it over to Olivia and Farin for distribution. We just need to ensure nothing's miscounted. #speaker=Cooper #left_portraits=cooper_half #voice=day_3_cooper_3.1_alright_frank #subtext=Pointing to crates and sacks, his tone practical but encouraging.

Looks like a lot to keep straight. Hope I don’t mess up too badly. #speaker=Frank #left_portraits=cooper_half #right_portraits=frank_half #voice=day_3_frank_3.1_looks_like_a_lot #subtext=Rubbing his neck, uneasy, eyes darting to the endless supplies.

You’re a former fisherman, right? You tracked pounds of fish, maybe sales records. Compared to that, this is a cinch. You’ve got this. #speaker=Cooper #left_portraits=cooper_half #right_portraits=frank_half #voice=day_3_cooper_3.2_you're_a_former_fisherman #subtext=

Frank stands taller, Cooper’s words anchoring him. A spark of resolve lights his eyes as he dives in.

You’re right, let’s do this right. Show me how you count these. #speaker=Frank #left_portraits=cooper_half #right_portraits=frank_half #voice=day_3_frank_3.2_you're_right #subtext=

~ FadeAudioVolume("soothing_train_moving", 1, 3)
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ LoopAudio("chatter")
~ SetAudioVolume("chatter", 0.5)
~ ChangeScene("Dialog")

Main Passenger Car - Mid-Morning: The main car is crowded, lit by pale light filtering through frosted windows. Villagers tidy blankets or pass canteens, their breath clouding in the chilly air. Mara moves through, checking on passengers. Bobby sits alone, arms crossed, staring out at swirling snow. Sara and Tim share a blanket nearby, whispering.

Routine takes root, hygiene checks and small talk fill the hours, but not all hearts are light. Mara, ever vigilant, seeks to bridge the gaps routine cannot fill.

~ SetAudioVolume("soothing_train_moving", 0.3)
~ FadeAudioVolume("chatter", 0, 3)
~ Delay(3)
~ StopAudio("chatter")

Everyone, keep covering those coughs. If you feel off, tell me or Arthur. So far, so good, let’s keep it up. #speaker=Mara #right_portraits=mara_half #voice=day_3_mara_3.1_everyone_keep_covering #subtext=Her voice steady, though her eyes show some fatigue.

The role stresses her more than she expected, but she pushes on.

Hey, Bobby, you doing okay? Looks like you could use a chat. #speaker=Mara #left_portraits=mara_half #voice=day_3_mara_3.2_hey_bobby #subtext=Approaching Bobby.

Okay? Hmph. Just thinking about the capital. They started this whole mess, both sides, fighting like fools. Right now, a bunch of losers coping, waiting for another war. Imagine starting something that divided everyone, then wanting to be the holy symbol of unity. Must be nice, it’s something only they can pull out of their ass, wave it around, then expecting us to appreciate it. #speaker=Bobby #left_portraits=mara_half #right_portraits=bobby_half #voice=day_3_bobby_3.1_okay_hmph_just_thinking #subtext=Scowling, arms crossed.

His bitter voice draws glances. #left_portraits=mara_half #right_portraits=bobby_half

I get why you’d think that. But the capital’s got villagers like us now, from all over. Everyone is feeling the war’s weight too. Why else would they send this train? #speaker=Mara #left_portraits=mara_half #right_portraits=bobby_half #voice=day_3_mara_3.3_i_get_why #subtext=Hesitant but earnest.

Bobby, the capital’s as weary of war as we are. They need us, especially the children, who had no part in starting it. We’ve got to help rebuild, even if you dislike the leaders. Your anger’s better spent helping those who weren’t involved. #speaker=Arthur #left_portraits=arthur_half #right_portraits=bobby_half #voice=day_3_arthur_3.1_bobby_the_capital #subtext=Joining in, voice warm.

You don’t have to worry about me taking care of our own, but the rest of them, I’ll see what they have to say first, which probably won’t be much. I’m not just going to blindly trust them again without knowing their long-term goal. #speaker=Bobby #left_portraits=arthur_half #right_portraits=bobby_half #voice=day_3_bobby_3.2_you_don't_have_to_worry #subtext=Leaning back, less tense.

A spark of insight flickers as Mara and Arthur’s words chip away at his distrust. #left_portraits=arthur_half #right_portraits=bobby_half

~ FadeAudioVolume("soothing_train_moving", 0, 2)
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("normal_train_moving")
~ StopAudio("soothing_train_moving")
~ FadeBackground("locomotive_interior_color", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Locomotive Cab - Afternoon: The cab is a maze of dials, levers, and gauges, lit by harsh overhead lights. The air smells of coal and heat. Samson sits at the controls, eyes on the tracks. Owen tends the firebox, coal dust smudging his face. Heidi stands nearby, the three cramped but focused. Snow blurs the windshield as wind howls outside.

~ FadeAudioVolume("normal_train_moving", 0.3, 2)
~ Delay(3)

Samson, how’s she holding up? The weather’s seems rougher than planned. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half #voice=day_3_heidi_3.1_samson_how_she_holding_up #subtext=Arms crossed, voice calm but probing, eyes on the gauges.

Colder than usual, Captain. Minus thirty out there. The engine’s steady, but we’re pushing the limit to keep the cars warm if it stays this cold. Overtax it, and the steel could crack. We’re going slightly faster than normal per your request. HQ warned before departure of colder than usual temperatures during this journey. Ten miles per hour is safer, but it also puts us in a tighter spot if we stay out here too long… #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half #voice=day_3_samson_3.1_colder_than_usual_captain #subtext=Adjusting dials, serious.

We need to trust HQ. Let’s maintain this speed for now; it’s only slightly faster, we can reel it back if weather doesn’t improve. We should hear another train’s trumpet soon to confirm our position. If we don’t in a few days, we might be too far behind. Can we speed up if needed? #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half #voice=day_3_heidi_3.2_we_need_to_trust_hq #subtext=

Maybe, but it’s a gamble. Owen, what do you think? #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half #voice=day_3_samson_3.2_maybe_but #subtext=Rubbing his chin, calculating.

Hmm… we would need to check the boiler and couplings more often to avoid stress, but... she can handle it if pushed, though. #speaker=Owen #left_portraits=heidi_half #right_portraits=owen_half #voice=day_3_owen_3.1_hmm_we_would_need #subtext=Tending the firebox, voice steady.

Their eyes meet Heidi’s, resolute but cautious. She nods firmly.

Good. Keep her steady for now, but be ready. #speaker=Heidi #left_portraits=heidi_half #right_portraits=owen_half #voice=day_3_heidi_3.3_good_keep_her_steady #subtext=

The locomotive’s pulse mirrors the journey’s stakes, steady but fragile. Heidi, Samson, and Owen brace for the silence ahead, trusting the trumpets to guide them.

~ FadeAudioVolume("normal_train_moving", 0, 3)
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ StopAudio("normal_train_moving")
~ LoopAudio("soothing_train_moving")
~ LoopAudio("chatter")
~ SetAudioVolume("chatter", 0.5)
~ ChangeScene("Dialog")

Main Passenger Car - Late Afternoon: Heidi steps into the bustling car as villagers fold blankets, pass canteens, and share rations. Soft murmurs mix with train chugs and occasional laughter. Olivia and Farin stand near the center, gesturing animatedly. Sara and Tim watch, giggling.

As the day wanes, routine holds the car together, but monotony gnaws. Olivia and Farin, ever the spark, seek to lift spirits with their playful debate.

~FadeAudioVolume("chatter", 0, 1)
~FadeAudioVolume("soothing_train_moving", 0.3, 1)
~Delay(2)

I’m telling you, a dance night’s the way to go! Gets everyone moving, warms the car, stretches some limbs. #speaker=Olivia #left_portraits=olivia_half #voice=day_3_olivia_3.1_i'm_telling_you_a_dance_night #subtext=Hands on hips, teasing.

~StopAudio("chatter")

Dance? Half these folks can barely stand! Storytime’s better, kids will love it, adults can relax. #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.1_dance_half_these_folk #subtext=Rolling her eyes, playful.

She faces Sara and Tim, drawing their attention. #left_portraits=olivia_half #right_portraits=farin_half

What do you two think? Story time or bad dancing? #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.1.2_what_do_you_two_think #subtext=

Stories! I want to hear about the capital! #speaker=Sara #left_portraits=olivia_half, #right_portraits=farin_half,sara_half #voice=day_3_sara_3.1_stories_i_want #subtext=Eyes sparkling, voice bright.

Yeah, stories! Maybe about other trains? #speaker=Tim #left_portraits=olivia_half,tim_half #right_portraits=farin_half,sara_half #voice=day_3_tim_3.1_yeah_stories #subtext=

Hmph, alright, storytime wins. But I’m picking the first tale… hmm, something with adventure, and maybe romance. #speaker=Olivia #left_portraits=olivia_half,tim_half #right_portraits=farin_half,sara_half #voice=day_3_olivia_3.2_hmph_alright_storytime_wins #subtext=Pouting, mock-defeated.

Eww, no romance! #speaker=Tim #center_portraits=tim_half #voice=day_3_tim_3.2_eww_no_romance #subtext=

Yay! Storytime! #speaker=Sara #center_portraits=tim_half,sara_half #voice=day_3_sara_3.2_yay_storytime #subtext=

That’s settled. We’ll plan it for tonight after supper. Let’s tell the Captain once she returns. #speaker=Farin #center_portraits=farin_half #voice=day_3_farin_3.2_that's_settled #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot_night_1840", 5, false)
~ ChangeScene("Dialog")

Main Passenger Car - Night: The car is dimly lit, flickering lights casting shadows on huddled villagers. Blankets spread across seats and floors, some holding ration cups. The train is stopped for maintenance, its hum replaced by the faint creak of cooling steel. Soft murmurs and occasional laughter mix with distant clanks from maintenance tools.

Olivia and Farin stand near the center, gesturing as Heidi enters the main passenger car. Their energy is contagious. #center_portraits=farin_half,olivia_half

. #center_portraits=farin_half,olivia_half
~ PlayAudioWithDuration("heidi_walking1_volumeup", 4)

Captain, we’ve got it! Storytime tonight, perfect way to end the day. Everyone shares a tale, boosts morale. What do you think? #speaker=Olivia #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_olivia_3.3_captain_we_got_it_storytime #subtext=Excited, gesturing.

It’ll bring everyone closer. We can gather everyone during supper, positive stories only, to keep spirits up. #speaker=Farin #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_farin_3.3_it'll_bring_everyone_closer #subtext=Nodding, eager, smiling.

That’s a great idea. Mental health is just as important for their physical health. Sometimes people forget something as simple as being positive boosts our immune system. But let’s think things through a bit. Farin you mentioned positive stories only. How do you plan on going about making sure that’s the case? There are people who might take advantage of the situation to air grievances. I’m sure everyone has their own story that might be connected to the war. I doubt it’s all positive. That could tank morale, and have the opposite effect we wanted. #speaker=Heidi #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_heidi_3.4_that's_a_great_idea #subtext=Thoughtful, but also calculated.

Easy fix! We tell them upfront: positive stories only. If someone starts ranting or crying, we kick them out into the frozen wasteland, and they can take their doom and gloom with them! #speaker=Farin #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_farin_3.4_easy_fix #subtext=Grinning, playful.

Farin gives Heidi a wink, her tone half-serious. #left_portraits=farin_half,olivia_half #right_portraits=heidi_half

I see, I believe that to be a great solution. Fewer passengers means fewer sick ones. Might even save us some rations if they don’t make it back. Let us prepare the storytime. If need be, encourage as many sad stories as possible. This would be a good time for us to re-examine our potential supply shortage. #speaker=Heidi #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_heidi_3.5_i_see_i_believe #subtext=Serious, her dry humor eluding her

I knew you’d like that one Captain. #speaker=Farin #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_farin_3.5_i_knew_you'd_like_that_one #subtext=Smiling, unfazed by her captain dark jest

Okay enough! No kicking people into the snow. The positive rule’s good, but if someone gets negative, we can quietly direct them to stop and sit down. These folks are kind, they’ll understand we need positivity right now. #speaker=Olivia #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_olivia_3.4_okay_enough_no_kicking #subtext=Annoyed, hands on hips

Fine, fine, Miss Serious. Your ways works. #speaker=Farin #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_farin_3.6_fine_fine_miss_serious #subtext=Shrugging, teasing

Very well, it’s agreed then. Positive stories only, gentle redirects if needed. Make it happen tonight. I’m off to check supplies. #speaker=Heidi #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_heidi_3.6_very_well_it's_agreed_then #subtext=

But just in case they don’t listen when we tell them to stop, perhaps ki- #speaker=Heidi #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_heidi_3.7_but_just_in_case #subtext=

NO KICKING! They will listen. Just... just go check on the supplies, Captain. #speaker=Olivia #left_portraits=farin_half,olivia_half #right_portraits=heidi_half #voice=day_3_olivia_3.5_no_kicking #subtext=Firm, small shout.

Heidi walks away, Farin walked away as well to continue with her daily routine. #left_portraits=olivia_half

Olivia grabs her arm, stopping her. Villager nearby glances over, curious. #left_portraits=olivia_half

Farin wait… #speaker=Olivia #left_portraits=olivia_half #voice=day_3_olivia_3.6_farin_wait #subtext=Hesitant, but sincere.

What is it? You seem a bit serious. You know we were just joking about kicking them out right? #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.7_what_is_it #subtext=A bit surprised.

No, it’s not about that, it’s about earlier, during our introduction. I really want to know what it was that the captain ask you to do. I really don’t remember, if it was that important, there’s no reason why I would have refused the captain’s request. I promise I won’t get mad; I just want to know. #speaker=Olivia #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_olivia_3.7_no_it's_not_about_that #subtext=

Pffft, Hahahaha! You’re telling me you’ve been holding onto that? #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.8_pfft_hahahaha #subtext=Trying her best to hold in her laugh but couldn’t.

It’s not funny, I’m serious! #speaker=Olivia #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_olivia_3.8_it's_not_funny #subtext=Showing signs of annoyance.

Olivia, there was no such thing. I was just joking; the captain probably caught on and dragged it out. She never asked me to do anything important. #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.9_olivia_there_was_no_such_thing #subtext=Wiping a small bit of tears away.

You two... I’m going to … #speaker=Olivia #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_olivia_3.9_you_two_i'm_going_to #subtext=Visibly annoyed.

Ah ah ah, stop right there. You said you wouldn’t get mad, didn’t you? If anything, I’m the one that is mad. #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.10_ah_ah_ah_stop_right_there #subtext=Responding quickly.

Oh really? And tell me why would you be the one that’s mad? #speaker=Olivia #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_olivia_3.10_oh_really #subtext=Agitated.

Because you thought I was out here trying to steal your spotlight next to the captain. At least now I know you don’t see me as a friend, but as competition, perhaps an enemy. It seems I better do a double take each time I turn away from you. #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.11_because_you_thought_I_was #subtext=Sarcastic, teasing.

No.. that’s not what I— #speaker=Olivia #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_olivia_3.11_no_that's_not_what_i #subtext=Showing signs of slight regret.

Don’t worry, from now on I won’t get in your way. Starting now and until we arrive at the capital, we’re done, no more friendship. I won’t talk to you and you won’t need to talk to me either unless absolutely necessary. #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_3_farin_3.12_don't_worry_from_now_on #subtext=

Her tone is dramatic, a playful grin betraying her tease as she starts to walk away. #left_portraits=olivia_half

No, wait! I didn’t mean it like that! Farin, I’m sorry - let’s plan the storytime together, or.. and I’ll sing for you! Come on! Stop playing around, you can’t joke about something like friendship! #speaker=Olivia #center_portraits=olivia_half #voice=day_3_olivia_3.12_no_wait_i_didn't_mean #subtext=Panicked, reaching out

Olivia’s voice cracks, eyes wide as she follows Farin, flustered, tugging at Farin’s sleeve, while Farin is proud of her achievement. Farin’s tease leaves Olivia scrambling, their bond a spark in the car’s heavy air. As night nears, the promise of stories draws the villagers closer.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("ch3_pg1_storytime_top", 2, false)
~ Delay(2)
~ ChangeScene("Dialog")

Welcome to storytime! Rules are simple: keep it positive, something that lifts us up. That’s what we all need right now. Tell us more about yourself, a funny moment, or perhaps future goals. Who’s first? #speaker=Farin #voice=day_3_farin_3.13_welcome_to_storytime #subtext=Standing at the center, voice warm.

No need to be shy! Everyone gets a turn. #speaker=Olivia #voice=day_3_olivia_3.13_no_need_to_be_shy #subtext=Smiling encouragingly.

Both their voice is warm, smile encouraging. Villagers shift, some eager, others hesitant.

~ ChangeScene("Blank")
~ FadeBackground("passenger_depot_night_1840", 1, false)
~ ChangeScene("Dialog")

I’ll go. I don’t want to dive too much into the war, but I think this is a good chance for everyone to learn from mistakes made before this all started. We can build something even better this time around. They say “you can only make what you can imagine”, so I think if we imagine a better future, we can build that future for everyone. During the war, fishing was my life. Demand for fish shot up, every catch fed soldiers and families. Felt like my nets held the world together, so as bad as it was, there was a tiny bit of light during that dark time. Oh, and Bobby here, he fished too, till a stray missile blew up his boat during the night! Called me, yelling about his deck on fire. Funniest thing I ever heard, ahahahah! Had to find another job afterward, it’s why he’s a logger now. #speaker=Frank #center_portraits=frank_half #voice=day_3_frank_3.3_i'll_go_i_don't_want_to_dive #subtext=Standing, tone proud.

He laughs, glancing at Bobby. #center_portraits=frank_half

Yeah, real hilarious, Frank. Keep laughing. #speaker=Bobby #center_portraits=frank_half #voice=day_3_bobby_3.3_yeah_real_hilarious #subtext=Arms crossed, annoyed but smirking faintly

Fate, Mr. Bobby. That missile knew you weren’t catching anything anyway. I can’t imagine Sir Bobby pulling in a single salmon on his days off. He’d scare the fish away with all that… emotion. #speaker=Heidi #center_portraits=heidi_half #voice=day_3_heidi_3.8_fate_mr_bobby #subtext=Standing tall, mischievous.

Her retort draws chuckles from the crowd. #center_portraits=heidi_half

Not catching? I’m a veteran! Won first place in three fishing competitions! You capital folks wouldn’t know a fish if it bit you! #speaker=Bobby #left_portraits=heidi #right_portraits=bobby_half #voice=day_3_bobby_3.4_not_catching_i'm_a_veteran #subtext=Standing, arms folded, voice booming.

I believe I would out-fish you, blindfolded, King Bobby. I’ve never caught a fish, but I’ve read manuals. Fishing takes a calm mind and body. I see, now I see why Sir King God Mr. Bobby wastes so much energy being angry—he’s trying to tire himself out and weaken himself to end up buried in these frozen lands. That way he can avoid losing a fishing battle to the death. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_3_heidi_3.9_i_believe_i_would_out_fish #subtext=Smirking, challenging.

Challenge accepted! When we hit the capital, it’s you and me, a fishing contest! I’ll show you greatness, death itself couldn’t stop me! #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_3_bobby_3.5_challenge_accepted #subtext=

His passion ignites the car, villagers clapping. #left_portraits=heidi_half #right_portraits=bobby_half

The storytime circle weaves tales of post-war Alaska. Loss, resilience, and joy, knitting the passengers closer, each story a step toward renewal.

Villagers share tales; a woman recalls a pre-war festival; a man describes building his first home. Sara and Tim listen wide-eyed, the mood lifting.

Wonderful stories! Who’s next? #speaker=Farin #center_portraits=farin_half #voice=day_3_farin_3.14_wonderful_stories #subtext=Gesturing, encouraging.

I’ve got one. #speaker=Heidi #voice=day_3_heidi_3.10_i've_got_one #subtext=

She steps forward, trumpet at her side, grin unsettlingly confident. Her loyal crew exchanges nervous glances, villagers curious. #center_portraits=heidi_half

Uh, Captain, maybe save your energy. Your role’s critical, let us handle the small stuff. #speaker=Cooper #center_portraits=heidi_half #voice=day_3_cooper_3.3_uh_captain #subtext=Stepping closer, nervous

Yeah, Captain, we’ve got this. Plenty of folks still want a turn. #speaker=Olivia #center_portraits=heidi_half #voice=day_3_olivia_3.14_yeah_captain_we've_got_this #subtext=Nodding urgently

Exactly! You’ve got enough on your plate. #speaker=Farin #center_portraits=heidi_half #voice=day_3_farin_3.15_exactly_you've_got_enough #subtext=Her voice is high-pitched, worried

As Captain, I should participate. A good story boosts morale, and since I scored highest in all categories at graduation, I’m qualified to tell the best one. Their health is on the line, after all. #speaker=Heidi #center_portraits=heidi_half #voice=day_3_heidi_3.11_as_captain_i_should #subtext=Calmly.

Uh, what’s the story about, Captain? #speaker=Cooper #center_portraits=heidi_half #voice=day_3_cooper_3.4_uh_whats_the_story_about #subtext=Rubbing his neck, cautious.

A romantic comedy about a guy named Bobby, who couldn’t resist a beautiful woman named Heidi. Their age gap shook his confidence, but her grace and charm drove him to pursue her like no one else. #speaker=Heidi #center_portraits=heidi_half #voice=day_3_heidi_3.12_a_romantic_comedy #subtext=Dramatic, hands spread

What?! I didn’t consent to this! This story’s blasphemy before it begins! #speaker=Bobby #center_portraits=heidi_half #voice=day_3_bobby_3.6_what_i_didn't_consent #subtext=Jaw dropped, head pointing directly at Heidi

~ FadeBackground("black", 5, false)

Heidi’s ridiculous tale unfolds, her terrible humor sparking laughter. Bobby’s protests fuel the joy, knitting the night in light. The car buzzes with mirth, villagers relaxed, some wiping tears of laughter.

~ ChangeScene("Blank")
~ FadeBackground("passenger_depot_night_1840", 3, false)
~ Delay(2)
~ ChangeScene("Dialog")

Several minutes later after stories and laughter

If anyone would like to go outside a bit to stretch, please do. This might be the warmest we will ever be. Headquarter notify us before departure it will only get colder from now on. #speaker=Olivia #center_portraits=olivia_half #voice=day_3_olivia_3.15_if_anyone_would_like #subtext=Instructing.

Yeah everyone! Go ahead and hang outside a bit to get some fresh air into your system. I doubt we will be able let our body move about as much after today. #speaker=Farin #center_portraits=olivia_half,farin_half #voice=day_3_farin_3.16_yeah_everyone_go_ahead #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 2, false)
~ LoopAudio("chatter")
~ ChangeScene("Dialog")

Villagers murmurs, some decide to stay in their seats, others saw it as a once in a lifetime opportunity until they reach the capital. The weather allows for people to stretch their legs outside.

Heidi offers a single trumpet for the kids to share, keeping a reserve on hand. She steps outside into the back of the car once more. This time not for a signal, but to play a melody for this rare, beautiful night.

~ StopAudio("soothing_train_moving")
~ StopAudio("chatter")
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ PlayAudio("vast_sky")
~ PanBackground("ch3_pg3_storytime_color",52, false)
~ Delay(52)
~ PanBackground("ch3_pg2_storytime_color", 28, false)
~ Delay(28)
~ PanBackground("train_under_star_color_crop", 22, false)
~ Delay(22)
~ FadeBackground("black", 4, false)
~ Delay(4)
~ FadeBackground("train_under_star_color", 6, false)
~ Delay(35)
~ ChangeScene("Blank")
~ FadeBackground("black", 2, false)
~ PlayAudio("steam_train_full_moving")
~ ChangeScene("Dialog")

Soon the train’s chugging resumes, maintenance complete. Villagers settle under blankets, whispering or silently resting. Playful nudges reminiscent of the recent stories make clear the memory circle did what it was designed to do.

// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3
// End of Chapter 3

~ ChangeScene("Title")

Chapter 4 Day 4\\n<>
Alertness

~ ChangeScene("Blank")
~ FadeBackground("ch_4_intro", 5, false)
~ LoopAudio("soothing_train_moving")
~ LoopAudio("chatter")
~ SetAudioVolume("chatter", 0.4)
~ ChangeScene("Dialog")

Main Passenger Car - Afternoon: The main car is packed, lit by dim overhead lights and the faint glow of a coal-fired heater. Villagers huddle under blankets, some coughing softly, others whispering. The air smells of coal and damp wool. Mara and Arthur stand before Heidi, who’s at the car’s front, trumpet strapped to her chest. The train chugs slowly, steam hissing, snow pelting the frosted windows.

Afternoon on Day 4 brings a chill deeper than the typical Alaskan cold. Whispers of fatigue spread through the car, and Tim’s lightheadedness signals a creeping threat. The train’s warmth, fueled by coal and hope, faces its first test as sickness looms.

~ ChangeScene("Blank")
~ FadeAudioVolume("chatter", 0, 3)
~ FadeAudioVolume("soothing_train_moving", 0.3, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("chatter")
~ FadeBackground("passenger_depot", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Captain, several people report feeling extremely tired. It might be the journey catching up. I’m most worried about the children, Tim’s lightheadedness has me concerned that it could worsen. #speaker=Mara #left_portraits=heidi_half #right_portraits=mara_half #voice=day_4_mara_4.1_captain_several_people #subtext=Slightly nervous, voice earnest.

Don’t worry too much, Mara. Olivia will care for Tim, as well as everyone else. We’ll handle anything, serious or not. #speaker=Heidi #left_portraits=heidi_half #right_portraits=mara_half #voice=day_4_heidi_4.1_don't_worry_too_much_mara #subtext=Calm, reassuring.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("tim_second_train_interior_color_resize", 3, false)
~ ChangeScene("Dialog")

Second Passenger Car: Tim sits in the spacious second car with a few adults, who clutch thermoses and offer verbal encouragement, waiting their turn to be checked. The car is quieter, the air cooler.

Olivia kneels beside Tim, her paramedic’s kit open. Tim, a wiry 12-year-old, swings his legs on a bench. His slight cough echoes, eyes drooping with fatigue.

Alright, Tim, let’s figure this out. Cough’s new, yeah? When did you start feeling woozy? #speaker=Olivia #center_portraits=olivia_half,tim_half #voice=day_4_olivia_4.1_alright_tim #subtext=Voice calm but firm, clipping a pulse oximeter to his finger

Not sure. This morning, maybe? Just… bleh. Head’s all spinny. #speaker=Tim #center_portraits=olivia_half,tim_half #voice=day_4_tim_4.1_not_sure #subtext=Shrugging, mumbling

~ PlayAudio("tim_cough")
He coughs again, drier this time. #center_portraits=olivia_half,tim_half

Any sore throat? Chills? #speaker=Olivia #center_portraits=olivia_half,tim_half #voice=day_4_olivia_4.2_any_sore_throat #subtext=

Nah. Just… bleh. #speaker=Tim #center_portraits=olivia_half,tim_half #voice=day_4_tim_4.2_nah_just_bleh #subtext=Swaying slightly

She shines a penlight into his eyes-pupils equal, reactive. No neurological red flags, but his lightheadedness concerns her. The oximeter shows 94%, low but not critical. #center_portraits=olivia_half,tim_half

You’ll be fine, Tim. Give me a second, okay? I’ll be right back. #speaker=Olivia #center_portraits=olivia_half,tim_half #voice=day_4_olivia_4.3_you'll_be_fine #subtext=Offering a calm smile

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ ChangeScene("Dialog")

Olivia crosses the vestibule to the main car, the door sliding shut. She faces Heidi, Mara, and Arthur, who await her update. #left_portraits=olivia_half

What’s Tim’s status? #speaker=Heidi #right_portraits=heidi_half #left_portraits=olivia_half #voice=day_4_heidi_4.2_what's_tims_status #subtext=

Nothing serious. He’s lightheaded and fatigued, likely from dehydration and poor sleep. The cold’s not helping. His cough suggests a mild viral bug. Maybe rhinovirus or early flu, not severe like bacterial pneumonia. I’ll give him ibuprofen to ease his symptoms. He can wear a mask and stay in a corner of the main car. #speaker=Olivia #right_portraits=heidi_half #left_portraits=olivia_half #voice=day_4_olivia_4.4_nothing_serious #subtext=

If needed, we could use the second car for quarantine. #speaker=Heidi #right_portraits=heidi_half #left_portraits=olivia_half #voice=day_4_heidi_4.3_if_needed_we_could #subtext=

I considered that, but most adults show fatigue too. Tim’s the only one coughing, likely due to his vulnerable age. Heating a whole second car for one person isn’t worth it, Captain. #speaker=Olivia #right_portraits=heidi_half #left_portraits=olivia_half #voice=day_4_olivia_4.5_i_considered_that #subtext=

I understand. I trust your judgment, Olivia. Proceed with your plan. #speaker=Heidi #right_portraits=heidi_half #left_portraits=olivia_half #voice=day_4_heidi_4.4_i_understand_i_trust #subtext=

I’ll sit near Tim to monitor him and keep him company. No one his age should be alone. #speaker=Olivia #right_portraits=heidi_half #left_portraits=olivia_half #voice=day_4_olivia_4.6_ill_sit_near_tim #subtext=

Hear that, Arthur? Tim’s going to be fine! #speaker=Mara #left_portraits=olivia_half #right_portraits=mara_half #voice=day_4_mara_4.2_hear_that_arthur #subtext=More joyful.

Anything we can do for him? #speaker=Arthur #left_portraits=olivia_half #right_portraits=arthur_half #voice=day_4_arthur_4.1_anything_we_can_do #subtext=

No need, Olivia’s got it. She’ll talk to him, tell him stories, and keep his spirits up while monitoring his health. You won’t find anyone better for this. #speaker=Heidi #right_portraits=arthur_half,heidi_half #voice=day_4_heidi_4.5_no_need_olivia's_got_it #subtext=

Thank you, Captain! I appreciate your trust. #speaker=Olivia #center_portraits=olivia_half #voice=day_4_olivia_4.7_thank_you_captain #subtext=Saluting, beaming.

You’ve earned it. Though I’m a bit worried about your storytelling skills, especially for someone like Tim who requires something more imaginative. Want to borrow one of mine? I know a great story about a cow, a spaceship, and four feet of rope. #speaker=Heidi #center_portraits=olivia_half,heidi_half #voice=day_4_heidi_4.6_you've_earned_it #subtext=Dryly

Thanks… but I’ve got this, Captain. I’ll think of something to keep Tim entertained. #speaker=Olivia #center_portraits=olivia_half,heidi_half #voice=day_4_olivia_4.8_thanks_but_ive_got_this #subtext=Respectfully declining

If you insist. #speaker=Heidi #center_portraits=olivia_half,heidi_half #voice=day_4_heidi_4.7_if_you_insist #subtext=

Olivia sighs in relief, shuddering at the thought of Heidi’s story. #center_portraits=olivia_half,heidi_half

Glad Tim’s okay. If he’s in a corner, how about we have folks write him get-well letters? Tear paper in half for cards-he can read them while recovering. #speaker=Farin #right_portraits=farin_half #voice=day_4_farin_4.1_glad_tim's_okay #subtext=Overhearing, stepping closer.

Can I help? I want to write one too! #speaker=Sara #right_portraits=farin_half,sara_half #voice=day_4_sara_4.1_can_i_help #subtext=Tugging Farin’s hand, unnoticed until now.

That’s a well-thought-out idea, Farin. I see no flaws. Proceed alongside Olivia’s plan. #speaker=Heidi #left_portraits=heidi_half #right_portraits=farin_half,sara_half #voice=day_4_heidi_4.8_that's_a_well_thought_out #subtext=

Sara, help me pass out paper for everyone to write on. We’ll gather their thoughts for Tim. #speaker=Farin #left_portraits=heidi_half #right_portraits=farin_half,sara_half #voice=day_4_farin_4.2_sara,_help_me_pass_out_paper #subtext=Smiling down at Sara.

Yes! Let’s do it now! #speaker=Sara #left_portraits=heidi_half #right_portraits=farin_half,sara_half #voice=day_4_sara_4.2_yes_let's_do_it_now #subtext=Eyes wide, brimming with excitement.

She pulls Farin’s hand, eager to speed up Tim’s get-well cards, thrilled by her first big task. #left_portraits=heidi_half #right_portraits=farin_half,sara_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("supply_car_resize_1920", 3, false)
~ ChangeScene("Dialog")

Supply Car - Moments Later: The supply car is cluttered with crates and burlap sacks, lit by a few light bulbs. The train chugs slowly, steam hissing faintly, snow thickening outside. Frank and Cooper count supplies, clipboards in hand.

I’m getting the hang of this. It’s meticulous, but not too bad. Still, what happens if something big goes wrong? We can’t just stop and turn back. Folks are already on edge. A bad event could spark trouble. #speaker=Frank #left_portraits=cooper_half #right_portraits=frank_half #voice=day_4_frank_4.1_im_getting_the_hang_of_this #subtext=

Don’t let it eat at you, Frank. Captain Heidi’s got this. She might look young, but she graduated top of her class, outshone folks twice her age. As a fisherman, you know worst-case scenarios are always possible, no sugarcoating it. But dwelling on them? That’s a trap. Focus on our roles; keep the car warm; rations accounted for; and trust the others to do the same. #speaker=Cooper #left_portraits=cooper_half #right_portraits=frank_half #voice=day_4_cooper_4.1_don't_let_it_eat_at_you #subtext=Leaning on a crate, reassuring.

You’re right. Nose to the grindstone. Let’s get these rations ready, folks will need them tonight. #speaker=Frank #left_portraits=cooper_half #right_portraits=frank_half #voice=day_4_frank_4.2_you're_right_nose_to #subtext=

One thing, Heidi really the top of her class? Not just you boosting her? #speaker=Frank #left_portraits=cooper_half #right_portraits=frank_half #voice=day_4_frank_4.3_one_thing_heidi_really_top #subtext=

Surprisingly, yeah! Hard to believe with her odd humor, but she’s the real deal. Don’t tell Captain I said that, she’ll get overconfident. #speaker=Cooper #left_portraits=cooper_half #right_portraits=frank_half #voice=day_4_cooper_4.2_surprisingly_yeah #subtext=He winks.

Deal. Let’s keep her humble. #speaker=Frank #left_portraits=cooper_half #right_portraits=frank_half #voice=day_4_frank_4.4_deal_let's_keep_her_humble #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Their laughter lifts the car’s mood as they stack rations in sync.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("supply_car_resize_1920", 3, false)
~ Delay(3)
~ PlayAudioWithDuration("arranging_supply_edit", 4)
~ ChangeScene("Dialog")

27, 28, 29, 30. We’re on track with consumption. Oh, Captain, didn’t see you. Something up? #speaker=Cooper #center_portraits=cooper_half,frank_half #voice=day_4_cooper_4.3_27_28_29_30 #subtext=

Good afternoon, Cooper, Frank. Tim’s stable, he’s in a corner of the main car with Olivia monitoring him. His immune system’s holding strong. The war rages on between him and the evil that seeks his end. His enemy has underestimated him. #speaker=Heidi #left_portraits=cooper_half,frank_half #right_portraits=heidi_half #voice=day_4_heidi_4.9_good_afternoon_cooper_frank #subtext=

Umm, I think I have the slight idea of what you are trying to say, Ms. Captain. But from the pieces I can glue together, I’m thinking Tim is going to be okay. #speaker=Frank #left_portraits=cooper_half,frank_half #right_portraits=heidi_half #voice=day_4_frank_4.5_umm_i_think_i_have_the_slight #subtext=Confused look.

Also, a small change: distribute rations as usual but also ask people if they want a little extra. Comply with their requests as needed. #speaker=Heidi #left_portraits=cooper_half,frank_half #right_portraits=heidi_half #voice=day_4_heidi_4.10_also_a_small_change #subtext=

More food? I thought we were rationing fixed amounts. #speaker=Frank #left_portraits=cooper_half,frank_half #right_portraits=heidi_half #voice=day_4_frank_4.6_more_food #subtext=Confused.

Something happen, Captain? #speaker=Cooper #left_portraits=cooper_half,frank_half #right_portraits=heidi_half #voice=day_4_cooper_4.4_something_happen_captain #subtext=

Fatigue, stress, and anxiety are creeping in, per Arthur, Mara, and Olivia’s reports. Keeping everyone healthy now prevents worse issues later, which would burn more supplies. We’ll hit a supply station in a few days. Extra food now boosts immune systems. I’ll ask Samson and Owen to increase heat slightly, as some show mild health concerns. #speaker=Heidi #left_portraits=cooper_half,frank_half #right_portraits=heidi_half #voice=day_4_heidi_4.11_fatigue_stress_and_anxiety #subtext=

Understood, Captain. I’ll ensure rations are distributed as requested. #speaker=Cooper #center_portraits=cooper_half #voice=day_4_cooper_4.5_understood_captain #subtext=Saluting, determined.

Thank you, Cooper. They say men like a little meat on a woman, let’s maintain that aesthetic for all the ladies on the train to keep humanity going. #speaker=Heidi #center_portraits=heidi_half #voice=day_4_heidi_4.12_thank_you_cooper #subtext=

Uh… #speaker=Frank #center_portraits=frank_half #voice=day_4_frank_4.7_uh #subtext=

That’s all. #speaker=Heidi #center_portraits=heidi_half #voice=day_4_heidi_4.13_that's_all #subtext=

~ PlayAudio("heidi_walking1_volumeup")
She exits, leaving Frank and Cooper exchanging amused glances. #center_portraits=cooper_half,frank_half

~ FadeBackground("black", 4, false)

Evening slides in as afternoon fades. Extra rations and coal’s steady burn shield against sickness, but the cost weighs heavy. Heidi’s gamble trusts the supply station ahead.

~ StopAudio("soothing_train_moving")
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("rear_platform", 3, false)
~ Delay(3)
~ LoopAudio("steam_train_full_moving")
~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0.7)
~ ChangeScene("Dialog")

Train’s Rear Platform - Evening: The train stops for maintenance, snow burying its wheels, steel gleaming under faint starlight. Heidi stands bundled in her coat, trumpet in hand. Steam swirls, mixing with falling snow. The wind bites her face, the sky a dull gray.

As the trumpet signal nears, Heidi steps into the cold, ears straining for other trains’ calls. Everyone’s songs mapping their own journey, but today… something’s wrong.

~ FadeAudioVolume("steam_train_full_moving", 0.3, 3)
~ FadeAudioVolume("cold_strong_wind", 0.3, 3)
~ Delay(3)

That’s not right. Too faint… I can barely make out the tune. I believe that’s Jean’s song. #speaker=Heidi #center_portraits=heidi_half #voice=day_4_heidi_4.14_that's_not_right #subtext=Tense, voice low.

~ ChangeScene("Blank")
~ FadeAudioVolume("steam_train_full_moving", 0.3, 3)
~ FadeAudioVolume("cold_strong_wind", 0.3, 3)
~ Delay(3)
~ FadeBackground("black", 2, false)
~ Delay(2)
~ StopAudio("steam_train_full_moving")
~ StopAudio("cold_strong_wind")
~ FadeBackground("locomotive_interior_color", 3, false)
~ LoopAudio("normal_train_moving")
~ ChangeScene("Dialog")

Locomotive Car - Moments Later: The locomotive is a maze of dials and levers, lit by glowing gauges. Owen sits at the controls, swapping roles with Samson, who tends the firebox, stoking it as needed. The air smells of coal and heat as the train stalls for more maintenance.

~ FadeAudioVolume("normal_train_moving", 0.3, 2)

Samson, Owen, meet me in the command car. We need to have a small group meeting with the whole crew there. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half,owen_half #voice=day_4_heidi_4.15_samson_owen_meet_me #subtext=

~ ChangeScene("Blank")
~ FadeAudioVolume("normal_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("nornmal_train_moving")
~ FadeBackground("command_car_color", 3, false)
~ LoopAudio("soothing_train_moving")
~ SetAudioVolume("soothing_train_moving", 0.3)
~ ChangeScene("Dialog")

Command Car: Half-filled with supplies, the other half a cramped space for crew talks. Heidi stands, arms crossed, as the crew gathers.

Did you hear that signal? It was a whisper, even outside. Doubt anyone inside caught it. #speaker=Heidi #center_portraits=heidi_half #voice=day_4_heidi_4.16_did_you_hear_that_signal #subtext=Voice sharp.

I heard a faint hum, thought it was the wind with all the talking inside. #speaker=Olivia #center_portraits=olivia_half #voice=day_4_olivia_4.9_i_heard_a_faint_hum #subtext=Uneasy.

Same. It was faint, wasn’t it? Odd for a routine signal. #speaker=Farin #center_portraits=farin_half #voice=day_4_farin_4.3_same_it_was_faint #subtext=

I caught a bit. Sounded like a trumpet, but that might just be me because I was expecting a trumpet sound. If it was too far off though, something’s up. #speaker=Cooper #center_portraits=cooper_half #voice=day_4_cooper_4.6_i_caught_a_bit #subtext=

You’re right. That signal was too faint. The other train’s much farther ahead than it should be. We’ve been on pace, so they must be moving too fast, likely an emergency. Engine trouble, sickness, something big might be happening on their end. #speaker=Heidi #left_portraits=heidi_half #voice=day_4_heidi_4.17_you're_right #subtext=Pacing, thoughtful.

Captain, should we speed up? If they’re in trouble, being closer means we can help sooner. The boiler’s holding, but more coal could also strain her. #speaker=Owen #left_portraits=heidi_half #right_portraits=owen_half #voice=day_4_owen_4.1_captain,_should_we_speed #subtext=Urgent.

Hmm... Let’s not. Our passengers come first. A cold snap could hit, and we’re farther from a supply station than they are. Speeding up risks our coal and engine. They’ll be fine at the station. We’ll stick to our pace. #speaker=Heidi #left_portraits=heidi_half #right_portraits=owen_half #voice=day_4_heidi_4.18_hmm_lets_not #subtext=

I’ll double-check parts during maintenance to ensure we’re ready if you change your mind. #speaker=Samson #left_portraits=heidi_half #right_portraits=owen_half,samson_half #voice=day_4_samson_4.1_i'll_double_check_parts #subtext=

That’s final. We maintain our pace but stay alert for future issues. #speaker=Heidi #left_portraits=heidi_half #right_portraits=owen_half,samson_half #voice=day_4_heidi_4.19_that's_final #subtext=

The crew salutes, dispersing to their roles. The faint trumpet’s warning lingers, a shadow over the train’s chug.

~ ChangeScene("Blank")
~ FadeAudioVolume("soothing_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("soothing_train_moving")
~ LoopAudio("normal_train_moving")
~ FadeBackground("locomotive_interior_color", 3, false)
~ ChangeScene("Dialog")

~ FadeAudioVolume("normal_train_moving", 0.3, 3)
Locomotive Car - Night: Heidi stands with Samson and Owen, the air thick with coal dust. The temperature drops sharply.

Samson, it’s dropping too fast. How’s the boiler? I’m thinking we stop early to avoid straining the pipes. It’s a cold snap. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half,owen_half #voice=day_4_heidi_4.20_samson_it's_dropping_too_fast #subtext=

It’s holding, but working hard. Feels like minus forty out there. How long might this snap last you reckon? #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half,owen_half #voice=day_4_samson_4.2_it's_holding_but #subtext=Wiping his brow, nodding.

Hopefully just tonight, then we can move tomorrow. Worst case, it’s days, delaying us. If it lingers, the trumpet system’s useless. We’re the last train this month, with no one behind to help. We need to play it more cautious than the other trains since it could result in us being alone. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half,owen_half #voice=day_4_heidi_4.21_hopefully_just_tonight #subtext=Hand on chin, recalling data.

Alone’s tough. We’re burning coal nonstop, combined with the extra heat you ordered. We’re within limits for the supply station, but what if we gather wood to burn instead? #speaker=Owen #left_portraits=heidi_half #right_portraits=samson_half,owen_half #voice=day_4_owen_4.2_alone's_tough_we're_burning #subtext=

Wood’s a good backup, but the weather’s against us. Chopping risks frostbite, and we’d need passengers’ help. That plus remember recently they remove all objects with potential for major harm. For now, stick with coal. We have a large buffer until the supply station. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half,owen_half #voice=day_4_heidi_4.22_wood's_a_good_backup #subtext=Nodding, pragmatic.

Agreed. We’ll keep the fire hot. You call the shots, Captain. #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half,owen_half #voice=day_4_samson_4.3_agreed_we'll_keep_the_fire_hot #subtext=

Let’s halt now and ride out the night. #speaker=Heidi #center_portraits=heidi_half #voice=day_4_heidi_4.23_let's_halt_now #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ PlayAudio("steam_train_stopping")

The train halts, its steel heart stilled against the cold’s assault. Snow buries the wheels, the main car’s windows glowing faintly with coal fire’s warmth. Wind roars relentlessly, steel creaking as the cold tightens its grip, setting the stage for days of ice and dwindling hope.

~ Delay(5)

// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===
// === End of Chapter 4 ===

~ ChangeScene("Title")

Chapter 5 Day 5\\n<>
The Frost Bites Back

~ ChangeScene("Blank")
~ FadeBackground("passenger_depot", 5, false)
~ LoopAudio("soothing_train_moving")
~ ChangeScene("Dialog")

Main Passenger Car - Morning: The main car is cramped, dim lights flickering, the coal heater’s glow battling the heavy air. Blankets pile in corners, awaiting use. Tim huddles in his quarantine corner, Olivia tending to him. Sara sits nearby, watchful. Outside, snow buries the train, wind roaring. The train sits motionless, steel creaking against the freeze.

Day 5 dawns, the cold locking the train in a steel cocoon. Tim’s sickness and dwindling coal cast shadows, but Heidi’s voice cuts through, a beacon for the days ahead.

~ FadeAudioVolume("soothing_train_moving", 0.3, 2)

Morning, everyone. This cold snap’s stopped us, and it’s not letting up soon. My crew will distribute reserve blankets. We’re burning coal fast to keep everyone warm, but we must stretch it when possible. Please help us layer blankets over windows and doors to block drafts. Mara, Arthur, could you get everyone to tie them together. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.1_morning_everyone #subtext=Professional

Her voice is steady, eyes sweeping the car. Villagers nod, some shifting nervously. #center_portraits=heidi_half

Got it, Captain. Everyone, please grab a blanket, start tying. #speaker=Mara #center_portraits=mara_half,arthur_half #voice=day_5_mara_5.1_got_it_captain #subtext=Nodding, eager

Her tone rallies passengers as she heads to a pile. #center_portraits=mara_half,arthur_half

Come my friends, small work makes a big difference. Let us trap in the warmth. #speaker=Arthur #center_portraits=mara_half,arthur_half #voice=day_5_arthur_5.1_come_my_friends #subtext=Encouraging

Passengers shuffle, tying blankets with thread, hands busy. 

The resupply station’s close. Coal, food; we will be able to restock soon. No need to worry about running dry. This is just a precaution. Stay positive, help each other, and we’ll get through. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.2_the_resupply_station's_close #subtext=Assuring

Her tone lifts, sparking relieved murmurs. Villagers smile faintly, tension easing. #center_portraits=heidi_half

More supplies? That’s good, right, Tim? #speaker=Sara #center_portraits=sara_half,tim_half #voice=day_5_sara_5.1_more_supplies #subtext=Voice bright, glancing at Tim

Tim nods weakly, showing slight improvement, buoyed by the card’s encouragement. #center_portraits=sara_half,tim_half

Heidi’s words kindle relief, the resupply a distant star. Blankets rise like walls, a fragile shield against the cold, as the car turns inward, seeking warmth in work and hope.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Main Passenger Car - Afternoon: Blankets drape windows and doors, dimming the car but trapping heat. Heidi gathers a group of men near the car’s exit, their coats bulky.

Gentlemen, Samson and Owen need help. They can manage alone, but I want them rested in case mechanical issues arise. Can a few of you shovel coal into the firebox? They’ll guide you, so no worries about the process. We’ll keep this up until we move again. Any volunteers would greatly be appreciated. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.3_gentlemen_samson_and_owen #subtext=Calm but serious

Several men raise hands, eager to contribute. #center_portraits=heidi_half

I give thanks for your bravery. May you all find loving wives who rarely falter, perhaps swayed only once, if ever, by misguidance. They will not have witness your courage on this day, may they see the light in your handsome, brave faces once they come crawling back. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.4_i_give_thanks_for_your_bravery #subtext=Grateful, dryly humorous

She raises a fist, lost in her odd fantasy. The men half-raise fists, bemused. #center_portraits=heidi_half

It’s freezing out there, run fast, stay bundled. Tell Owen or Samson to take a break and return here as there isn’t much room in the locomotive car. We’ll keep three in the locomotive: two firemen, one in charge, until the storm dies. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.5_its_freezing_out_there #subtext=

Olivia, set up a rest area opposite Tim’s corner for these men when they return. We can’t have a bunch of people spreading coal dust all over the passenger car, especially near Tim and potential future patient. Let us continue to keep the second car clean for health checks. We’ll use a quasi-quarantine here and preserve the other car for real emergency. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.6_olivia_set_up_a_rest_area #subtext=

Yes, Captain. I’ll use blankets to create a barrier. #speaker=Olivia #center_portraits=olivia_half #voice=day_5_olivia_5.1_yes_captain_i'll_use_blankets #subtext=

~ ChangeScene("Blank")
~ FadeAudioVolume("soothing_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ StopAudio("soothing_train_moving")
~ PlayAudio("metal_door")
~ Delay(3)
~ LoopAudio("cold_strong_wind")
~ LoopAudio("running_through_snow")
~ ChangeScene("Dialog")

The first pair of volunteers jump into the cold, pushing their feet toward the front locomotive, the snow trying to impede their steps, the wind corroborating with the snow.

~ ChangeScene("Blank")
~ FadeAudioVolume("cold_strong_wind", 0, 3)
~ FadeAudioVolume("running_through_snow", 0, 3)
~ Delay(3)
~ StopAudio("cold_strong_wind")
~ StopAudio("running_through_snow")
~ LoopAudio("normal_train_moving")
~ PlayAudio("locomotive_door")
~ Delay(2)
~ FadeBackground("locomotive_interior_color", 3, false)
~ ChangeScene("Dialog")

Locomotive Cab: The cab glows with gauge lights, steam swirling, thick with coal dust. Samson stokes the firebox, sweat on his brow. The volunteers enter, shivering, snow dusting their coats.

~ FadeAudioVolume("normal_train_moving", 0.3, 3)

The volunteers relay Heidi’s plan. Samson hesitates, trusting his own strength, but yields to her order. He heads to the main car, leaving Owen with the two men.

Here’s the deal, everyone: shovel coal steadily, not too fast. We need an even fire. I’ll watch the first shift and rest when I can. #speaker=Owen #center_portraits=owen_half #voice=day_5_owen_5.1_heres_the_deal_everyone #subtext=He demonstrates, his tone practical

Easy enough! Always wanted to try this! You know, before this war started, we had to pay to try this. #speaker=Man5 #center_portraits=owen_half #voice=day_5_man5_5.1_easy_enough #subtext=Digging into the coal pile, energy infectious

Owen’s lessons turn volunteers into firekeepers, their breath fogging in the cab’s heat. The firebox roars, defying the freeze. The men’s found story to tell, lifting the mood.

~ ChangeScene("Blank")
~ FadeAudioVolume("normal_train_moving",0, 2)
~ Delay(2)
~ FadeBackground("black", 2, false)
~ Delay(2)
~ StopAudio("normal_train_moving")
~ FadeBackground("passenger_depot", 3, false)
~ LoopAudio("soothing_train_moving")
~ ChangeScene("Dialog")

~ FadeAudioVolume("soothing_train_moving", 0.3, 3)
Main Passenger Car - Evening: Heidi pulls Olivia, Farin, and Cooper aside near the car’s rear, away from passengers. Blankets block drafts, the car warmer but dim.

We’re rationing our own food, villagers come first, especially Tim and the fatigued. Cooper, double-count supplies with Frank to ensure we’re tight. We’ll skip one meal until we reach the resupply station. #speaker=Heidi #center_portraits=heidi_half,cooper_half,olivia_half,farin_half #voice=day_5_heidi_5.7_we're_rationing_our_own_food #subtext=Whispering, cautious

On it, Captain. I’ll run the numbers twice with Frank. #speaker=Cooper #center_portraits=heidi_half,cooper_half,olivia_half,farin_half #voice=day_5_cooper_5.1_on_it_captain #subtext=

He heads to the supply car. #center_portraits=heidi_half,olivia_half,farin_half

Guess it’s time to slim down, huh? More for the kids. #speaker=Olivia #center_portraits=heidi_half,olivia_half,farin_half #voice=day_5_olivia_5.2_guess_it's_time_to_slim_down #subtext=Grinning, playful

No more terrible rations? I thought we were getting bad news! #speaker=Farin #center_portraits=heidi_half,olivia_half,farin_half #voice=day_5_farin_5.1_no_more_terrible_ration #subtext=Chuckling
~ Delay(8)

Her laugh eases the group, positivity shining. #center_portraits=heidi_half,olivia_half,farin_half

~ ChangeScene("Title")

Chapter 6 Day 6\\n<>
Glimmer

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ ChangeScene("Dialog")

Main Passenger Car - Afternoon (Day 6): The car is cozier, blankets secure, coal heater glowing. Olivia and Farin sit with kids, including Sara, quietly play on spare trumpets. Adults cluster nearby, sharing stories.

Okay, kids, blow gently, short puffs, like this. #speaker=Farin #right_portraits=farin_half,sara_half #voice=day_5_farin_5.2_okay_kids_blow_gently #subtext=Holding a trumpet, encouraging

~ PlayAudio("farin_short_trumpet")
~ Delay(8)
She plays a wobbly but clear scale. Sara tries, grinning. #right_portraits=farin_half,sara_half

~ StopAudio("farin_short_trumpet")
Like this? #speaker=Sara #right_portraits=farin_half,sara_half #voice=day_5_sara_5.2_like_this #subtext=Excited, trumpet in hand

~ PlayAudio("trumpet_silly")
Her puff produces a squeak, drawing giggles. She glances at Tim, who smiles, showing recovery but fidgeting, eager to join. #right_portraits=farin_half,sara_half

Hey, Tim, the faster you recover, the sooner you’ll blow a doot. Focus on getting better, okay? You’re looking stronger each day. #speaker=Olivia #left_portraits=olivia_half,tim_half #right_portraits=farin_half,sara_half #voice=day_5_olivia_5.3_hey_tim_the_faster_you_recover #subtext=

Tim looks determined. With each rest, he will have enough energy to play the loudest note ever. #left_portraits=olivia_half,tim_half #right_portraits=farin_half,sara_half

Perfect, Sara! Keep practicing, you’ll signal trains in no time. #speaker=Farin #right_portraits=farin_half,sara_half #voice=day_5_farin_5.3_perfect_sara #subtext=Clapping, warm

She guides another kid’s grip. #right_portraits=farin_half,sara_half

Excuse me, everyone. I would like to hear your plans for the capital. What plan do you have once we arrive? I’ll note them for the authorities to help you settle. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.8_excuse_me_everyone #subtext=

She stands firm, voice carrying hope. #center_portraits=heidi_half

I would like to start a community garden again, good soil, fresh crops. Feed folks like before the war. That is if there is anything left in these bones. #speaker=Arthur #center_portraits=bobby_half,arthur_half,mara_half #voice=day_5_arthur_5.2_i_would_like_to_start #subtext=Smiling, thoughtful

His steady voice sparks nods. #center_portraits=bobby_half,arthur_half,mara_half

Fishing, what else? I’ll show the capital how it’s done. I haven’t forgotten our duel. #speaker=Bobby #center_portraits=bobby_half,arthur_half,mara_half #voice=day_5_bobby_5.1_fishing_what_else #subtext=Leaning forward, eager

His fierce grin draws laughs. Heidi smirks nearby. #center_portraits=bobby_half,arthur_half,mara_half

I’d like to teach kids, adults, anyone. I can assist teachers there; I’m sure they are short on hands for menial tasks, which I wouldn’t mind helping out with. Every little thing helps in times like this. #speaker=Mara #center_portraits=bobby_half,arthur_half,mara_half #voice=day_5_mara_5.2_i'd_like_to_teach_kids #subtext=Soft, hopeful

Her quiet voice shines with resolve. #center_portraits=bobby_half,arthur_half,mara_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ FadeAudioVolume("soothing_train_moving", 1, 5)
~ ChangeScene("Dialog")

Volunteers dashes to the cab, blankets hold firm, Olivia checks Tim (steadily improving), Cooper counts rations, coal piles shrink. On Day 6 night, the car glows, kids play trumpets softly, adults whisper plans.

The last few days pass like a blur, the freeze unrelenting but the car enduring. Tim stabilizes, coal burns low, but shared dreams and the resupply’s promise keep spirits aloft.

~ ChangeScene("Title")

Day 7\\n<>
Logistic

~ StopAudio("soothing_train_moving")
~ ChangeScene("Blank")
~ FadeBackground("train_resupply_station_color", 8, false)
~ LoopAudio("steam_train_with_whistle")
~ ChangeScene("Dialog")

Stash Town - Morning: The train halts in a snow-choked town, half-built buildings crumbling under reconstruction scars. Sheds marked for coal, food, and water stand silent, doors ajar. Heidi steps off, coat now dusted with frost, trumpet strapped to her chest. Samson, Cooper, Olivia, and Farin follow, their breath fogging in the near -20°F air. The main car’s windows glow, passengers peering out.

Day 7 dawns with hope, the stash town a lifeline after the cold’s toll. Placed along paths to the capital, these abandoned towns hold supplies for rescue trains, awaiting future reconstruction.

~ FadeAudioVolume("steam_train_with_whistle", 0, 2)
~ Delay(2)
~ StopAudio("steam_train_with_whistle")

Let’s move fast. Intel says coal is in the west shed, food and water in the east. Samson, Cooper, take the west; Olivia, Farin, you can pursue the east. Owen, keep the train ready. I’ll handle passenger concerns. Let’s restock quickly. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.9_lets_move_fast #subtext=Pointing, commanding

Her voice is crisp, eyes scanning the horizon. The crew nods, splitting off. #center_portraits=heidi_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)

~ ChangeScene("Comic")
~ PlayAudio("running_on_gravel")
West Shed: A bare shed, coal bins empty. Samson and Cooper stand inside, faces grim, snow drifting through the open door. #image=ch5_pg1_color #duration=15

~ StopAudio("running_on_gravel")
Nothing… not a lump of coal. This isn’t right. #speaker=Samson #voice=day_5_samson_5.1_nothing_not_a_lump #subtext=Alarm

This spells trouble for us and the train ahead. If they took our supplies, they’re short and moving fast, like their faint signal suggested. #speaker=Cooper  #voice=day_5_cooper_5.2_this_spells_trouble_for_us #subtext=

Never seen this before. Stashes are always stocked. A huge emergency must’ve forced them to take more. Let’s report to the Captain. #speaker=Samson #voice=day_5_samson_5.2_never_seen_this_before #subtext=Sighing, rubbing his neck

~ ChangeScene("Blank")
~ FadeBackground("black", 2, false)
~ PlayAudio("running_on_gravel")

~ ChangeScene("Comic")
~ PlayAudio("running_on_gravel")
East Shed: The food shed is barren, crates gone, shelves empty, water barrels dry. Olivia and Farin stand frozen, flashlights cutting through dust. #image=ch5_pg2_color #duration=15

~ StopAudio("running_on_gravel")
Empty? How? There should be barrels, sacks… something! Can’t believe they cleaned this out completely before we got here. #speaker=Olivia # #voice=day_5_olivia_5.4_empty_how #subtext=Voice cracking, pointing

Her hands shake, frustration rising.

This isn’t protocol. No train’s ever cleared a stash. Something’s really wrong. #speaker=Farin #voice=day_5_farin_5.4_this_isn't_protocol #subtext=Clutching her flashlight, grim

~ ChangeScene("Blank")
~ FadeBackground("train_resupply_station_color", 3, false)
~ LoopAudio("winter_wind")
~ ChangeScene("Dialog")

Train Platform - Minutes Later: The crew regroups before Heidi, faces pale. Passengers watch from the car, murmurs rising. Snow falls heavier, wind biting.

~ FadeAudioVolume("winter_wind", 0.3, 2)
West shed’s bare, Captain. No coal, completely cleaned out. #speaker=Samson #left_portraits=heidi_half,cooper_half,samson_half #voice=day_5_samson_5.3_west_sheds_bare #subtext=Panting

We’ll need to rethink our journey from here. Did your side fare better Olivia? #speaker=Cooper #left_portraits=heidi_half,cooper_half,samson_half #voice=day_5_cooper_5.3_we'll_need_to_rethink_our_journey #subtext=Tone flat, weary

Same with food. East shed’s empty, not a crumb. We need a new plan. #speaker=Olivia #left_portraits=heidi_half,cooper_half #right_portraits=olivia_half,farin_half #voice=day_5_olivia_5.5_same_with_food #subtext=

This is a dilemma for sure. Our supplies should still get us close to the capital if everything goes perfectly. But several more blizzards or cold snaps could strand us. We’re still too far to be able to rely on the capital for help. Alright, we’ll aim for the nearest populated city and call for help. The train ahead, most likely Jean and his crew. He’s one of the best. If he took the stash, his train’s in deep trouble. #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=olivia_half,farin_half #voice=day_5_heidi_5.10_this_is_a_dilemma_for_sure #subtext=Calm, analyzing

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Jean’s Train, Locomotive Cab - Same Time: A cramped cab, gauges flickering, steam weak. Jean- 28 yrs of age, sits hunched, trumpet in hand, face etched with stress. Snow piles against the windshield, his train slowed.

Aboard Jean’s train, miles ahead, his choice to take the stash weighs heavy. It saved his passengers, but at a cost. One hour remains to signal Heidi, each minute a knot of regret.

One hour left… I hope they’re faring better. If I misjudged, I’ll never forgive myself. But this is Heidi, she’s a miracle worker with her smarts. She’ll get through anything. #speaker=Jean #voice=day_5_jean_5.1_one_hour_left #subtext=Gripping his trumpet, anxious

~ ChangeScene("Blank")
~ FadeAudioVolume("winter_wind", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("winter_wind")
~ FadeBackground("music_room_filler", 3, false)
~ ChangeScene("Dialog")

Military Music Class - Flashback: A classroom hums with trainees, charts of trumpet signals on the walls. Heidi, younger, sits attentively as Olga, a seasoned captain, and a second; a teacher discuss the trumpet system.

That’s why we signal at designated times, communicating back and forth to ensure clarity. We use a morse code method for critical messages, per the Alaska Railroad Institute. #speaker=Teacher #voice=day_5_teacher_5.1_that's_why_we_signal #subtext=

I think it’s a flawed system. I’d like to suggest an alternative. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.11_i_think_it's_a_flawed_system #subtext=Raising her hand

Silence fills the room, trainees stunned. No one has challenged the system before. #center_portraits=heidi_half

Miss Heidi, this isn’t the time for antics. The system’s proven, studied, and improved by experts. #speaker=Teacher #center_portraits=heidi_half #voice=day_5_teacher_5.2_miss_heidi #subtext=Sternly

But errors persist, some potentially fatal. It’s also highly inefficient as I stated before. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.12_but_errors_persist #subtext=

No system’s perfect. We can’t overhaul it for minor issues. #speaker=Teacher #center_portraits=heidi_half #voice=day_5_teacher_5.3_no_system's_perfect #subtext=

It’s not minor. It’s a fatal flaw and again, highly inefficient. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.13_it's_not_minor #subtext=

Wait, let Heidi speak. She’s one of our top students, and I think it would be interesting just to hear a crazy idea once in a while, to break up the same everyday routine. Heidi, what’s this flaw you speak of, and what’s your solution? #speaker=Olga #center_portraits=heidi_half voice=day_5_olga_5.1_wait_let_heidi_speak #subtext=Curious, cutting in

The back-and-forth system is too demanding. Mimicking conversation with Morse code notes is hard to hear when trains aren’t nearby one another, especially in bad weather or technical obstructions like mechanical delays, which currently represent over 30% of complaint cases, per reports. Instead of notes, we should use full songs, each tied to a situation. Conductors should all have their own arsenal of songs, making it easier to identify who’s signaling and their status. Even if parts of the song are missed, picking up on the composition through a few notes allows you to better guess which song they are playing and in turn better guess their situation. Recognizing a tune is simpler than catching every note, increasing communication distance and reducing miscommunication. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.14_the_back_and_forth_system #subtext=Standing up, prepared

A full song? What if someone needs specific help that requires back and forth communication? #speaker=Olga #center_portraits=heidi_half #voice=day_5_olga_5.2_a_full_song_2 #subtext=Thinking hard

They handle it themselves. Our training already emphasizes self-reliance. Prioritizing niche situations over clear mass communication isn’t ideal. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.15_they_handle_it_themselves #subtext=

Enough, Miss Heidi! Do you know who is here with us today? Might I remind you that this is Captain Olga; who invented the Trumpet Morse Code system before we even had any system. And yet you dar- #speaker=Teacher #center_portraits=heidi_half #voice=day_5_teacher_5.4_enough_miss_heidi #subtext=Snapping

Heidi, come to my office. We need to have a long chat. #speaker=Olga #center_portraits=heidi_half #voice=day_5_olga_5.3_heidi_come_to_my_office #subtext=Waving at the teacher to pause, smiling

Her tone is firm but intrigued.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("winter_wind")
~ FadeBackground("train_resupply_station_color", 3, false)
~ ChangeScene("Dialog")

Rear Platform, Heidi’s Train - Present: Heidi stands on the platform, the empty stash town looming. Farin stands behind her.

~ FadeAudioVolume("winter_wind", 0.3, 2)

Captain, playing earlier than usual? #speaker=Farin #center_portraits=farin_half #voice=day_5_farin_5.5_captain_playing_earlier_than_usual #subtext=

Yes. If I were Jean, I’d be anxious waiting to signal after taking the stash. I’ll let him know not to worry, we’re in this together. No need to beat him up for his choices. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.16_yes_if_i_were_jean #subtext=

Her words soothe the crew’s worries. Passengers gaze from the car, curious. #center_portraits=heidi_half

Heidi breathes deeply, playing “Shining Brass,” its notes soaring through the megaphone, wishing Jean’s train safety while hiding her own peril. #center_portraits=heidi_half

~ ChangeScene("Blank")
~ FadeAudioVolume("winter_wind", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(4)
~ StopAudio("winter_wind")
~ PlayAudio("shining_brass")
~ Delay(140)
~ FadeBackground("train_resupply_station_color", 3, false)
~ ChangeScene("Dialog")

Moments later, a sharp, strong trumpet echoes, Jean’s responded, signaling thanks.

That’s Jean! It’s clearer now, he’s slowed way down. They’re closer than we thought! #speaker=Olivia #voice=day_5_olivia_5.6_thats_jean #subtext=Eyes wide

They were moving fast before. Why slow now? We could catch up if we push. Captain, your orders? #speaker=Samson #left_portraits=samson_half #voice=day_5_samson_5.4_they_were_moving_fast #subtext=

Let’s catch up. #speaker=Heidi #center_portraits=heidi_half #voice=day_5_heidi_5.17_lets_catch_up #subtext=Determined

~ FadeBackground("black", 2, false)
~ Delay(2)
~ FadeBackground("cover_train_tender_color", 3, false)
~ LoopAudio("steam_train_full_moving")

The empty stash cuts deep, but Heidi’s trumpet and Jean’s reply weave trust across the snow. Her unspoken plan ignites the crew, their resolve a flame against the cold. The train looms, steam rising, ready for the fight ahead.

// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===
// === End of Chapter 5 ===

~ ChangeScene("Title")

Chapter 6 Day 8\\n<>
Heavy Metal Plan

~ ChangeScene("Blank")
~ FadeBackground("command_car_color", 5, false)
~ LoopAudio("insided_train")
~ ChangeScene("Dialog")

Command Car - Early Morning: The command car is brightened by early sun rays, cluttered with crates and sacks piled high with rations and gear. Heidi stands at the center, trumpet strapped to her chest, surrounded by her crew. Outside, the stash town’s empty sheds loom through a frosted window, snow falling lightly post-freeze.

~ FadeAudioVolume("insided_train", 0.3, 3)
Day 8 carries the sting of the empty stash, a wound in the train’s heart. In the command car, Heidi weaves a plan to outrun starvation and cold, her crew a shield between hope and panic.

First, we keep this quiet from the passengers. Protocol states we keep anxiety as low as possible. They’re anxious enough, and we’ve asked them to do more than their share. This news would dent the positivity we’ve built. Our supplies should reach the nearest populated city if we face no delays, but Alaska’s weather and mechanical risks make that unlikely. I’m sure everyone understand our current dilemma, let’s suggest ideas aloud. Anyone who wants to go first, can. #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.1_first_we_keep_this_quiet #subtext=Arms crossed, resolute

Wood’s the answer in case of fuel shortages. Forests line our route from here. When idling, we burn wood to save coal for colder days. Gathering will be impossible during times like those. We still got plenty of room in the supply car and second passenger car. If we can gather plenty of wood at once, we can continue using the coal without having to shuffle supplies around, which would waste more time. #speaker=Owen #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_owen_6.1_wood's_the_answer #subtext=Nodding, practical

The problem’s getting it. They stopped equipping trains with tools after that one fatal incident a few years back. You’d never know who has mental or emotional problem in our current climate. With crew sizes cut down, removing tools was an easy choice for HQ. #speaker=Samson #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_samson_6.1_the_problems_getting_it #subtext=

I’ll write a report asking to reinstate tools. Wood’s a guaranteed backup in most of Alaska, and the coal buffer assumes average delays. #speaker=Farin #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_farin_6.1_i'll_write_a_report #subtext=

Cooper, how’s the food? #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.2_cooper_how's_the_food #subtext=

We’ve got plenty. Good thing rations aren’t restaurant quality, so folks eat only what they need. It’ll last beyond our needs, even with delays. But I question our future. Things keep getting worse. Hunting could help in extreme cases: deer, rabbits, Alaska’s got them. But without tools, and with this weather, it’s tough. Hunting takes time we can’t spare. #speaker=Cooper #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_cooper_6.1_we've_got_plenty #subtext=

The crew’s voices are cautious, balancing training with risks and solutions. #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half

I’ve heard your concerns. We’ll gather wood if the coal is deemed too low to get us back safely. Samson and Owen will keep track of usage to alert us when necessary. Since it comes to this, for the tools: we’ll stop at every village or town, abandoned or destroyed, to scout for them, but we need a believable excuse. #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.3_i've_heard_your_concerns #subtext=Decisive

How about this, Captain? We say the capital requires us to assess village damage for reconstruction costs. It’s efficient, cheaper than sending a separate crew. It aligns with people’s view of the capital cutting costs, and villagers won’t know these areas are already accounted for. #speaker=Farin #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_farin_6.2_how_about_this_captain #subtext=

Nice, Farin. That’s a fair excuse for frequent stops. If they get suspicious, stick to that story. Second, we might need a rifle. It’s much faster than traps. The issue is hiding it. Passengers will notice, and bringing it aboard could cause commotion. #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.4_nice_farin #subtext=

Rifle and axes? That’s bold, Captain. Some might be fine, but others, distrusting the capital post-war, could panic seeing firearms. The axes will for sure raise suspicion. #speaker=Olivia #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_olivia_6.1_rifle_and_axes #subtext=

We can use a similar excuse. Say the capital ordered us to confiscate firearms for safety, tying it to village scouting. It strengthens our cover story. But as for the axes... #speaker=Farin #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_farin_6.3_we_can_use_a_similar #subtext=

How about we tell them it’s for trail clearing. Alaska’s storms can topple trees onto the tracks, happened in the past a few times according to records. The axes are for chopping branches, not logs for fuel. If anyone asks, we’re prepping for blockages ahead to keep the train moving. #speaker=Owen #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_owen_6.2_how_about_we_tell_them #subtext=

That’ll hold, Owen. I’ll mention it to the villagers during early announcement. Your capital mandate excuse is well crafted, Farin. Scout villages for damage, confiscate firearms. It’s all a lie, but it keeps everyone calm. In the case of the firearms, it’s highly unlikely we would need or find one. They already confiscated as many firearm as possible along this route, but by any chance they missed one, we should take full advantage of it. #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.5_that'll_hold_owen #subtext=

Now we need to discuss the empty sheds. They’ll notice if nothing’s loaded. How about we move some of our own crates. Empty ones, onto the platform and make a show of it. Villagers won’t know the difference from their windows. We’ll shuffle the same boxes back into the supply car, say it’s “organizing” for the next leg. Call it luck that there is no coal tower this far out from the capital. #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.6_now_we_need_to_discuss #subtext=

I would like to confirm your plan, captain: transport lots of empty crates off the train, then back onto the train to create an illusion of us loading coal and food onto the train. #speaker=Olivia #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_olivia_6.2_i_would_like_to_confirm #subtext=

Exactly right, Olivia. We should do this at night when their view is hindered. Make it loud; drag the crates, call out orders, let the passengers hear the effort. Cooper, when counting supplies, keep Frank away from it, make sure you’re the one watching over the empty crates. Other than Frank, no one else should be able to find any reason to check the crates so if we keep Frank at bay, it should all work out. #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.7_exactly_right_olivia #subtext=

We can pause Frank help, Captain. I can easily handle the rest of the counting myself. #speaker=Cooper #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_cooper_6.2_we_can_pause_frank_help #subtext=

Suddenly telling him to stop without a good reason will raise suspicion. #speaker=Heidi #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_heidi_6.8_suddenly_telling_him_to_stop #subtext=

I understand, captain. I’ll make sure to focus Frank’s attention toward the front of the supply car. #speaker=Cooper #center_portraits=heidi_half,olivia_half,farin_half,cooper_half,samson_half,owen_half #voice=day_6_cooper_6.3_i_understand_captain #subtext=

Any other concerns or disagreements? Speak now. #speaker=Heidi #center_portraits=heidi_half #voice=day_6_heidi_6.9_any_other_concerns #subtext=

Silence rises as the crew exchanges glances, nodding in agreement. #center_portraits=heidi_half

I’m good, Captain. It’s as thought-out as we can manage given our time and place. #speaker=Samson #center_portraits=heidi_half #voice=day_6_samson_6.2_i'm_good_captain #subtext=

Owen, Olivia, and Cooper nod, Farin beaming at her plan’s approval. #center_portraits=heidi_half

Then we sell this lie like it’s a cure for cancer. Move out. #speaker=Heidi #center_portraits=heidi_half #voice=day_6_heidi_6.10_then_we_sell_this_lie #subtext=

Heidi’s plan: tools, empty crates, a lie that binds the crew in a fragile pact. Wood and a blind narrative could stretch their lifeline, but passenger trust teeters.

~ ChangeScene("Blank")
~ FadeAudioVolume("insided_train", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("insided_train")
~ LoopAudio("soothing_train_moving")
~ FadeAudioVolume("soothing_train_moving", 0.3, 6)
~ FadeBackground("passenger_depot", 4, false)
~ ChangeScene("Dialog")

Main Passenger Car - Midday: The car is packed, blankets draped over laps, passengers huddled. Tim rests in his quarantine corner with a volunteer. Mara checks a villager, Arthur sits calmly, Sara near Tim. Heidi and her crew enter, standing at the front, faces composed but tense. Bobby leans against a wall, eyes narrowed. #left_portraits=olivia_half #right_portraits=farin_half

Olivia and Farin walk about, trying to get everyone’s attention. #left_portraits=farin_half #right_portraits=olivia_half

Excuse me, everyone. Captain Heidi has an important announcement. It’s small but crucial! #speaker=Olivia #center_portraits=olivia_half #voice=day_6_olivia_6.3_excuse_me_everyone #subtext=Cheerful, convincing

Please wrap up your conversations and give Captain Heidi your full attention. This won’t take long! #speaker=Farin #center_portraits=farin_half #voice=day_6_farin_6.4_please_wrap_up #subtext=Cheerful

Sorry for the disturbance. I would like to explain procedures my crew must follow, a direct orders from the capital that won’t affect your routine, given to us before we left. As we are nearing the capital, we’re required to make frequent stops for two reasons. First, we must assess nearby villages for reconstruction costs. It’s cheaper than sending a separate crew, as you know the capital loves cutting costs. We must also collect any firearms we find. I know the war’s left scars, and seeing weapons might stir unease, but we’ll follow protocol, emptying ammo and stashing them openly if we acquire any. We’re doing this to save the capital money, or so I’m told. Finally, we will be gathering axes and tools alike to deal with potential blockages on the track. It’s a rare occurrence, but better we account for it given the chance that tools might also be found during these frequent stops. As for the re-supply, I will have my crew rest for the remainder of this afternoon. Later tonight, my team will be loading on the extra coal and food: it might be a bit loud, so I would like to apologize early for the loud sound that’s likely to occur. There is no need for anyone to move a muscle. Your priority is to rest well, you being sick would cause more trouble. Thank you for giving me your time. #speaker=Heidi #center_portraits=heidi_half #voice=day_6_heidi_6.11_sorry_for_the_disturbance #subtext=Hands clasped, reassuring

Her confident stance eases the crowd. Most nod, but tension lingers.

Sounds clear, Captain. We’ll keep things steady, hygiene, warmth, same as before. A few stops won’t hurt too much. #speaker=Mara #center_portraits=mara_half #voice=day_6_mara_6.1_sounds_clear_captain #subtext=Nodding, supportive

Trust the crew, friends. They’ve cared for us with kindness. Let us focus on the road ahead together. #speaker=Arthur #center_portraits=arthur_half #voice=day_6_arthur_6.1_trust_the_crew_friends #subtext=Raising hands, warm

Bobby sits, arms crossed, silent. His narrowed eyes betray suspicion, but he holds his tongue, a low grumble barely audible. #center_portraits=bobby_half

Heidi’s words reassure, but cracks form. The lie holds, but Bobby’s gaze pierces, a spark of doubt. The train’s whistle blows, steam rising, as it lurches forward, leaving the empty stash town behind. #center_portraits=bobby_half

~ FadeBackground("black", 3, false)
~ Delay(3)

~ ChangeScene("Title")

Chapter 6 Day 9\\n<>
Looming Suspicion

~ ChangeScene("Blank")
~ FadeAudioVolume("soothing_train_moving", 1, 4)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ ChangeScene("Dialog")

Main Passenger Car - Morning, Day 9: First Stop: The car glows with coal heat, passengers settled but tense. Heidi’s crew prepares for the first of many stops, their hunt for tools veiled as training.

Day 9 marks the first stop, the crew’s search testing trust and time as coal dwindles and cold persists. A balance of internal and external strife linger as the day continue its beat.

~ FadeAudioVolume("soothing_train_moving", 0.3, 3)
~ Delay(3)

First stop, everyone. Cooper, Samson, check houses for tools: axes, saws, rifles. Confiscate any that you find. Olivia, Farin, check nearby sheds. Keep it quick, scout only close to the train; idling burns coal we don’t have #speaker=Heidi #center_portraits=heidi_half #voice=

Her voice is steady, eyes flicking to Bobby, who leans against a wall, silent. #center_portraits=heidi_half

~ StopAudio("soothing_train_moving")
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("snowy_torn_village", 3, false)
~ LoopAudio("cold_strong_wind")
~ ChangeScene("Dialog")

Villager Houses: A war-torn village, houses charred and looted, windows shattered. Samson and Cooper tread through snow, entering a gutted home, ash and rusted nails littering the floor.

~ FadeAudioVolume("cold_strong_wind", 0.3, 3)
~ Delay(3)
Damn, nothing but dust and empty houses. How are you holding up, Cooper? #speaker=Samson #left_portraits=samson_half #voice=day_6_samson_6.3_damn_nothing_but_dust #subtext=Kicking snow, grim

Same, nothing, it’s expected. Villagers likely took firearms and tools when fleeing the war, probably for the same reasons we need them. #speaker=Cooper #left_portraits=samson_half #right_portraits=cooper_half #voice=day_6_cooper_6.4_same_nothing_it's_expected #subtext=

Their search yields only scars, the war’s aftermath stark. The train’s coal ticks down, urging them back empty-handed. #left_portraits=samson_half #right_portraits=cooper_half

~ ChangeScene("Blank")
~ FadeBackground("another_snow_shed", 3, false)
~ ChangeScene("Dialog")

Scene: Village Shed - Day 9: A lone shed stands in a snowy field, door ajar, fresh footprints trailing into the woods, looks to be from an animal that was also scavenging. Olivia and Farin approach, flashlights cutting through the gloom, finding empty shelves.

No luck. There are tools: an electric drill, tape measure, clamps, rakes, wrench, shovel, but nothing we need. #speaker=Olivia #left_portraits=olivia_half #voice=day_6_olivia_6.4_no_luck_there_are_tools #subtext=

Seems like mostly electrical tools left. Not surprised, but we planned for multiple stops. We’ll find something next time. #speaker=Farin #left_portraits=olivia_half #right_portraits=farin_half #voice=day_6_farin_6.5_seems_like_mostly_electrical_tools #subtext=

Her optimism holds despite the shed’s emptiness. #left_portraits=olivia_half #right_portraits=farin_half

~ StopAudio("cold_strong_wind")
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("alaska_remote_village_1920", 3, false)
~ LoopAudio("winter_wind")
~ ChangeScene("Dialog")

Scene: Stop 2, Village Houses - Day 10: Houses collapse under snow, ash piles scattered. Owen joins Cooper, searching gutted homes as the train looms nearby, steam rising.

Empty again. I wish we could go deeper, where they usually store things. But the weather drops randomly, and getting back takes time. If we find nothing, it risks our fuel, and who knows what happens if the Captain has to search for bodies. I can only imagine the captain looking at our bodies and calling us pathetic… #speaker=Owen #left_portraits=owen_half #voice=day_6_owen_6.3_empty_again #subtext=

That’s a scary thought. What’s worse, Captain Heidi finding us dead, or alive and explaining why we disobeyed. #speaker=Cooper #left_portraits=owen_half #right_portraits=cooper_half #voice=day_6_cooper_6.5_that's_a_scary_thought #subtext=

They share a grim chuckle, the task binding them. #left_portraits=owen_half #right_portraits=cooper_half

~ StopAudio("winter_wind")
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("river_noise")
~ SetAudioVolume("river_noise", 0)
~ FadeAudioVolume("river_noise", 1, 4)
~ FadeBackground("frozen_river", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Scene: Stop 2, Mill - Day 10: A frozen river blocks a mill’s entrance, ice glinting under gray skies. Heidi and Olivia stand at the bank, snow swirling, the train idling nearby.

~ FadeAudioVolume("river_noise", 0.3, 3)
~ PlayAudio("snowy_footstep")
There’s another small village across this river. Doesn’t seem far off and we can get to it quickly without being too far from the train. The river is frozen though… #speaker=Olivia #center_portraits=olivia_half #voice=day_6_olivia_6.5_there's_another_small_village #subtext=

~ PlayAudio("ice_cracking_through")
She searches for a rock, but a boulder flies past, cracking the ice, which collapses.

That settles it, the ice on that river won’t hold. A makeshift bridge would take too long, and the war destroyed the only real one. If we try to cross it any other way, Captain might find our bodies down the river and well… try to imagine what the Captain might say if she found our bodies… #speaker=Farin #left_portraits=farin_half #right_portraits=olivia_half #voice=day_6_farin_6.6_that_settles_it #subtext=Grinning

She would probably stand there calling us pathetic… #speaker=Olivia #left_portraits=farin_half #right_portraits=olivia_half #voice=day_6_olivia_6.6_she_would_probably_stand_there #subtext=

Exactly, it’s another bust. Let’s head back with what optimism we’ve got left. #speaker=Farin #left_portraits=farin_half #right_portraits=olivia_half #voice=day_6_farin_6.7_exactly_it's_another_bust #subtext=

Their doubt grows, but Farin’s tone stays light. #left_portraits=farin_half #right_portraits=olivia_half

~ FadeBackground("black", 3, false)
~ FadeAudioVolume("river_noise", 0, 3)

~ ChangeScene("Title")

Chapter 6 Day 11

~ ChangeScene("Blank")
~ StopAudio("river_noise")
~ FadeBackground("black", 3, false)
~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0.3)
~ FadeBackground("village_shed_vertical", 3, false)
~ ChangeScene("Dialog")

Scene: Stop 3, Workshop - Day 11: A large workshop stands in a snowy village, its door ice-locked, a chain visible through a slit. Farin and Olivia ram the door, thuds echoing.

~ PlayAudio("door_smash")
~ SetAudioVolume("door_smash", 0.4)

Damn it, open up! #speaker=Olivia #voice=day_6_olivia_6.7_damn_it_open_up #subtext=Slamming her shoulder, determined

The door holds, a metal clank mocking their efforts.

~ PlayAudioWithDuration("running_fast_snow", 4)

Samson and Cooper sprint over, alarmed by the thuds.

What’s wrong? Thought you were in trouble! #speaker=Samson #left_portraits=samson_half,cooper_half #voice=day_6_samson_6.4_what's_wrong #subtext=Urgent, scanning

We see tools inside, maybe a saw. But there’s a metal lock or chain of some kind. We tried forcing our way in, but it’s too tight. #speaker=Olivia #left_portraits=samson_half,cooper_half #right_portraits=olivia_half #voice=day_6_olivia_6.8_we_see_tools_inside #subtext=Gasping, shoulder slightly bruised

You two don’t need to try, it won’t budge regardless of our size difference. Let’s split up and find something to break it open. #speaker=Farin #left_portraits=samson_half,cooper_half #right_portraits=olivia_half,farin_half #voice=day_6_farin_6.8_you_two_don't_need_to_try #subtext=

The crew scatters, searching for makeshift tools among the many sheds. Cooper finds a small shed nearby after many fail tries.

~ PlayAudio("shoulder_slam")
~ FadeBackground("shed_correct_color", 2, false)
Found it! Pitchfork, shovel, rakes, I’ll grab them! #speaker=Cooper #voice=day_6_cooper_6.6_found_it #subtext=Waving, excited

~ PlayAudioWithDuration("running_fast_snow", 3)

He runs back, tools in hand.

~ ChangeScene("Comic")
#image=ch6_pg1_color #duration=10

The group gathers, each grabbing a tool: shovels, pitchforks, rakes, no hammers or crowbars though that would have been ideal. They take turns striking the door’s same spot. Olivia and Farin, then Samson and Cooper. The wood splinters, a small hole forming.

~ PlayAudio("door_slam_multiple_fix")
~ Delay(2)
~ PlayAudio("door_slam_multiple_fix")
~ Delay(2)

Almost there, keep going! #speaker=Samson #voice=day_6_samson_6.5_almost_there_keep_going #subtext=

~ PlayAudio("door_slam_multiple_fix")
~ Delay(2)
~ PlayAudio("door_smash")
~ Delay(2)
~ ChangeScene("Dialog")

Bam! They puncture a larger hole, too small to climb through but weakening the surrounding wood. Each hit widens it, the crew’s optimism growing until the hole is wide enough for them to fit inside.

~ ChangeScene("Blank")
~ FadeAudioVolume("cold_strong_windd", 0.2, 3)

~ ChangeScene("Comic")
#image=ch6_pg2_color #duration=10

Jackpot! Let’s grab everything, axes, saws. We won’t get another chance like this. #speaker=Olivia #center_portraits=olivia_half #voice=day_6_olivia_6.9_jackpot #subtext=Running inside

Never thought I’d be this happy to see axes. #speaker=Farin #center_portraits=farin_half #voice=day_6_farin_6.9_never_thought #subtext=Grabbing tools carefully

Lend me an axe; I’ll break the lock on the front door so we can transport all of these out of here. #speaker=Cooper #center_portraits=cooper_half #voice=day_6_cooper_6.7_lend_me_an_axe #subtext=

The workshop yields its prize, the crew’s persistence paying off.

~ StopAudio("cold_strong_wind")
~ ChangeScene("Blank")
~ FadeBackground("passenger_depot", 3, false)
~ LoopAudio("soothing_train_moving")
~ ChangeScene("Dialog")

Scene: Main Passenger Car - Evening: The car glows with coal heat, blankets draped, passengers settled but tense. Heidi’s crew returns, carrying axes and saws. Bobby stands, eyes locked on the tools, face hardening as they dash to the supply car.

~ FadeAudioVolume("soothing_train_moving", 0.3, 3)
Bobby, a former logger, questions the truth from earlier as he witnesses the quantity of axes and saws. At minimum, a dozen, enough for a logging crew. His fists clench, jaw tight, but he holds his tongue.

Thank you for your patience with these stops. Good news, the team found some tools. Please ignore the rustling in the back. Let’s move forward. #speaker=Heidi #center_portraits=heidi_half #voice=day_6_heidi_6.12_thank_you_for_your_patience #subtext=

Her voice is calm, but Bobby’s silent suspicion pierces, a storm waiting to break. #center_portraits=heidi_half

The car dims, passengers huddle under blankets, seeking sleep. Bobby stares at the supply car, doubt masking his face. Heidi confers with her team, voices low. The train chugs, snow blurring outside, a fragile lifeline in the dark.

~ FadeBackground("black", 4, false)

// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===
// === End of Chapter 6 ===

~ ChangeScene("Title")

Chapter 7 Day 12\\n<>
The Truth Breaks

~ ChangeScene("Blank")
~ FadeBackground("supply_car_resize_1920", 5, false)
~ LoopAudio("soothing_train_moving")
~ ChangeScene("Dialog")

Supply Car - Early Morning: The train stops for maintenance, the supply car lit by Alaskan dusk filtering through frosted windows. Crates and sacks of rations clutter the space, axes and saws from the previous day’s haul stacked in a corner. Passengers in the main car eat and chat, unaware of brewing tension.

Day 12 dawns with the crew’s tool supply secured, but Bobby’s suspicions threaten to unravel their fragile trust. In the supply car, his logger’s eye cuts through the lie.

~ FadeAudioVolume("soothing_train_moving", 0.3, 3)
Bobby approaches, face stern, eyes fixed on the tools.

Let me help count rations. I logged trees for years, I can track cans and bags. #speaker=Bobby #left_portraits=bobby_half #voice=day_7_bobby_7.1_let_me_help_count_rations #subtext=Insistent

Two people are enough, Bobby. We don’t need extra hands. #speaker=Cooper #left_portraits=bobby_half #right_portraits=cooper_half #voice=day_7_cooper_7.1_two_people_are_enough_bobby #subtext=

You say that, but you’re out there doing the physical work and maintaining counts here as well. You’re more likely to get sick than me, if that happens, who takes your place? Your crew’s hands are tied if that happens. Let me practice with Frank today to learn the basics. If either of you are down, I’ll be ready to step in immediately without starting from scratch. #speaker=Bobby #left_portraits=bobby_half #right_portraits=cooper_half #voice=day_7_bobby_7.2_you_say_that_but #subtext=More demanding

That’s not such a bad idea, Cooper. Some basic knowledge could help if either of us gets sick. #speaker=Frank #left_portraits=bobby_half #right_portraits=cooper_half,frank_half #voice=day_7_frank_7.1_that's_not_such_a_bad_idea #subtext=Nodding

Hmm… I’m a bit shocked but also happy to hear you want to help Bobby. #speaker=Cooper #left_portraits=bobby_half #right_portraits=cooper_half,frank_half #voice=day_7_cooper_7.2_hmm_i'm_a_bit_shocked

Also, what about those axes? Let me check them out for you. I logged for years. Old blades like these can splinter or fly loose. Someone swings one wrong and it’s a broken arm or worse. I’ll make sure they’re safe for your crew. We can’t afford injuries out here. #speaker=Bobby #left_portraits=bobby_half #right_portraits=cooper_half,frank_half #voice=day_7_bobby_7.3_also_what_about_those_axe #subtext=

You’re right! I didn’t consider the safety on those old axes. Okay, Bobby, practice for a bit, check on those axes for me if you can as well. I’m glad you’re being proactive. Frank will teach you the basics then. #speaker=Cooper #left_portraits=bobby_half #right_portraits=cooper_half,frank_half #voice=day_7_cooper_7.3_you're_right #subtext=Considering

Why don’t you head to the front and talk to the villagers? You’re always back here, they barely know you. Frank can handle teaching me on his own. I think it’s a bit small for the three of us to be in here all at once. #speaker=Bobby #left_portraits=bobby_half #right_portraits=cooper_half,frank_half #voice=day_7_bobby_7.4_why_don't_you_head #subtext=

Good idea. We finished counting early. I’ll take a breather and get to know the villagers. Let me know if you need anything. #speaker=Cooper #left_portraits=bobby_half #right_portraits=cooper_half,frank_half #voice=day_7_cooper_7.4_good_idea_we_finished_counting #subtext=

He walks away, unaware of Bobby’s goal. #left_portraits=bobby_half #right_portraits=frank_half

Frank begins teaching Bobby to count supplies and distribute rations, but Bobby seems distracted, eyeing the tools.

You double-check this, then this… Hey, are you paying attention? #speaker=Frank #left_portraits=bobby_half #right_portraits=frank_half #voice=day_7_frank_7.2_you_double_check_this #subtext=

Yeah, yeah, just getting a full picture of where everything is. #speaker=Bobby #left_portraits=bobby_half #right_portraits=frank_half #voice=day_7_bobby_7.5_yeah_yeah_just_getting #subtext=He drifts past the tools near the front of the car, questioning their true purpose

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Main Passenger Car: Cooper chats with villagers, enjoying their stories-a rare break from his routine. Heidi notices, approaching with concern. #center_portraits=cooper_half

Cooper, what are you doing here? Aren’t you usually counting supplies during this time? #speaker=Heidi #left_portraits=cooper_half #right_portraits=heidi_half #voice=day_7_heidi_7.1_cooper_what_are_you_doing #subtext=

Oh, Captain, hey there! We finished early. Bobby insisted on helping, saying if Frank or I get sick, he’d be ready to step in. He’s learning the basics with Frank. Plus he wanted to check the safety on those axes. I think we overlooked that crucial detail. You know how he has been, seeing him wanting to help out was a big surprise to me. I couldn’t refuse his proactiveness. #speaker=Cooper #left_portraits=cooper_half #right_portraits=heidi_half #voice=day_7_cooper_7.5_oh_captain_hey_there #subtext=

Bobby… in the supply car… Cooper, you made a big mistake. Brace yourself. #speaker=Heidi #left_portraits=cooper_half #right_portraits=heidi_half #voice=day_7_heidi_7.2_bobby_in_the_supply_car #subtext=Sighing deeply

Captain, I’m sorry… is something wrong? #speaker=Cooper #left_portraits=cooper_half #right_portraits=heidi_half #voice=day_7_cooper_7.6_captain_i'm_is_something_wrong #subtext=Confused

Bobby’s a former logger. He’s with the tools that were collected yesterday. I highly doubt Bobby is volunteering out of love. Bobby’s not dumb, he will connect the dots in a way we might have missed. If that were to happen… #speaker=Heidi #left_portraits=cooper_half #right_portraits=heidi_half #voice=day_7_heidi_7.3_bobby's_a_former_logger #subtext=Another sigh

Cooper freezes, eyes widening as the realization hits. He darts to the supply car. #left_portraits=cooper_half #right_portraits=heidi_half

~ PlayAudio("sara_tim_footstep")
~ Delay(3)

Bobby stands at the entrance, frustration etched on his face. He glances at Cooper, then brushes past, tension thick. He strides to the car’s center, chatter quieting as passengers sense his mood. #center_portraits=bobby_half

Heidi stands firm, knowing what’s coming but not stopping it. #center_portraits=bobby_half

Got a question for the crew. You got enough coal and food to get us to the capital, or are we sitting on a lie? #speaker=Bobby #center_portraits=bobby_half #voice=day_7_bobby_7.6_got_a_question_for_the_crew #subtext=Loud, commanding

The car falls silent. Spoons clatter. Mara stiffens. Heidi closes her eyes, bracing for the fallout. #center_portraits=bobby_half

What does he mean by not enough coal and food? #speaker=Passenger2female #center_portraits=bobby_half #voice=day_7_passenger2female_7.1_what_does_he_mean #subtext=Confused

Is that true? You holding out on us? #speaker=Passenger3male #center_portraits=bobby_half #voice=day_7_passenger3male_7.1_is_that_true #subtext=To Heidi

Bobby, let’s talk this out quietly- #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.4_bobby_lets_talk_this_out_quietly #subtext=Trying to diffuse him

No! I saw those empty crates. If you were grabbing tools for clearing the tracks, you wouldn’t need that many axes. That’s enough for a full logging crew; you’re practically grabbing as many as you can get your hands on. I was questioning why you might need so much, you would only need a few axes to clear any blockade. Went and check on them crates you brought on the other day and lo and behold, they were empty. You need all these axes to cut wood for burning because the coal’s running low, ain’t that right? #speaker=Bobby #center_portraits=bobby_half #voice=day_7_bobby_7.7_no_i_saw_those_empty #subtext=Cutting him off

Passengers murmur, panic rising. Olivia looks to Heidi. Farin stands alert. Owen and Samson, in the locomotive, hear the commotion but focus on their roles. #center_portraits=bobby_half

Bobby, enough. You’re scaring folks. You don’t know for sure, and accusing Heidi’s crew like this is rude. #speaker=Mara #center_portraits=mara_half #voice=day_7_mara_7.1_bobby_enough #subtext=Standing, calm but firm

But what if he’s right? They aren’t saying he’s wrong! #speaker=Passenger1female #center_portraits=mara_half #voice=day_7_passenger1female_7.1_but_what_if_he's_right #subtext=To Mara

... #speaker=mara_half #center_portraits=mara_half

Yeah, I have some questions as well… #speaker=Frank #center_portraits=mara_half #voice=day_7_frank_7.3_yeah_i_have_some_question #subtext=Stunned after what he discover with Bobby

Heidi raises a hand, standing firm. Villagers’ faces turn grim. #center_portraits=mara_half

Bobby’s right. #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.5_bobbys_right #subtext=Steady

Gasps ripple through the car. Mara’s face shows disappointment, anxiety spiking.

Why didn’t you tell us? We’re freezing, and you’re keeping secrets? #speaker=Passenger2female #center_portraits=heidi_half #voice=day_7_passenger2female_7.2_why_didn't_you_tell_us #subtext=

You lied! What else are you hiding? #speaker=Passenger1male #center_portraits=heidi_half #voice=day_7_passenger1male_7.1_you_lied #subtext=Angry

... #speaker=heidi_half #center_portraits=heidi_half

You should’ve told us, Heidi. We’re not fragile. We deserved to know. #speaker=Mara #center_portraits=mara_half #voice=day_7_mara_7.2_you_should've_told_us #subtext=To Heidi, soft but sharp

To clarify, Bobby’s half right. We have enough coal to reach a nearby city, then catch a ride to the capital, but not for a straight path to the capital as previously planned. But our current supplies only hold if the weather doesn’t cause delays. I didn’t want you worrying more, as you were already dealing with fatigue from the war as well as the journey so far. Our protocol requires we prioritize lessening anxiety first and foremost. Had we mentioned the supply shortage, panic would have ensued; therefore, I had my crew devise a plan to minimize panic. I’m sorry for any lost trust. #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.6_to_clarify_bobby's_half_right #subtext=

~ PlayAudioWithDuration("angry_mob_loop", 3)
Her honesty doesn’t quell the uproar. The car erupts in shouts, some siding with Bobby, others pleading for calm. Bobby glares, fists clenched. #center_portraits=heidi_half

We could’ve handled it and even help in some way! You treat us like kids! #speaker=Passenger3female #center_portraits=heidi_half #voice=day_7_passenger3female_7.2_we_could've_handled_it #subtext=Yelling

You knew and said nothing till now? #speaker=Passenger2male #center_portraits=heidi_half #voice=day_7_passenger2male_7.1_you_knew #subtext=Angry

Tim and Sara sat silently along with the many other kids trying to assess the situation among the arguing adults. Olivia held Tim closer, assuring him everything is okay. His fever has improved but the intense scene playing in front worried Olivia. The anxiety caused by it could slow or null Tim recovery process which he has accumulated over the past several days. #center_portraits=tim_half,olivia_half,sara_half

~ PlayAudioWithDuration("trumpet_sharp", 3)
Heidi grabs her trumpet, blowing a sharp, deafening note. Passengers wince, covering ears. Silence follows. #center_portraits=heidi_half

If you keep yelling, I’ll stay silent and order my crew to do the same. You can all strategize alone if you wish. The likely outcome of that is we’ll die in this frozen hell if you plan among yourselves. Everyone is free to choose their path. I won’t stop you. #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.7_if_you_keep_yelling #subtext=Darkly sarcastic

The car goes dead quiet. Bobby blinks, caught off guard. Mara stares, shaken. #center_portraits=heidi_half

I apologize again for hiding it; there is no excuse for what I did, protocol or not. But our plan is sound. Originally we were only going to gather wood if we saw the coal supplies was running lower than estimated, but now that this is out in the open, my crew will gather wood at every other stop and ensure we have plenty of supplies to keep the train warm until reaching a populated city. No one needs to lift a finger, just stay warm, fed, and alive. We’ll handle the rest. #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.8_i_apologize_again_for_hiding_it #subtext=Calmer

Passengers murmur, unsure. Bobby’s face hardens, frustration boiling. Mara steps in. #center_portraits=bobby_half

Bobby, sit down. Let’s cool off. #speaker=Mara #center_portraits=boby_half,mara_half #voice=day_7_mara_7.3_bobby_sit_down #subtext=Gentle but firm

Bobby glares at Heidi, then storms to a corner seat, silent. Passengers eat in tense quiet. Heidi walks back to the command car, trumpet in hand, staring out a frosted window. #center_portraits=mara_half

... #speakker=Mara #center_portraits=mara_half

~ ChangeScene("Blank")
~ FadeAudioVolume("soothing_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("soothing_train_moving")
~ FadeBackground("alaska_forest", 5, false)
~ LoopAudio("forest_chopping_far_away")
~ ChangeScene("Dialog")

Montage: Wood-Gathering Stops - Days 13-14: The train idles in narrow clearings, engine ticking as it cools. Coal smoke thins against gray sky. The crew works methodically, axes rising and falling with disciplined rhythm, but each swing carries the weight of fatigue and unfamiliar demands.

Stop 1 - Day 13: Samson selects a straight spruce, tests it with a tap, then swings with controlled force, clean bite, but the frozen outer rings resist deeper cuts. He pauses, shakes out chilled hands, adjusts stance against the wind. Farin and Olivia gather smaller branches, dragging them in careful bundles to conserve energy.

Stop 2 - Day 13: Cooper probes a standing dead pine for soundness; it rings promising but yields uneven splits, much of the core punky from hidden rot. He switches to a greener trunk, chops steadily, but the wood burns wet and slow once loaded. Blisters form under gloves despite careful technique.

The piles accumulate, enough to stretch coal another day, but always less than hoped. Breath clouds thicker with each stop, fires in the cars stoked low and sputtering. From his corner seat, Bobby watches the crew's solid but labored efforts: the slight hesitation on knots, the extra swings needed for frozen bark, the missed opportunities for better dry inner wood. He knows shortcuts that could double their haul, but the sting of the earlier confrontation keeps his mouth shut, anger cooling into quiet resolve.

Each stop closes the same: loads hauled aboard in silence, trumpet signals sounding weary across the white expanse. The passengers feel the growing chill seep deeper, yet the crew persists without complaint, their training holding them steady even as limits show.

~ ChangeScene("Blank")
~ StopAudio("forest_chopping_far_away")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("soothing_train_moving")
~ SetAudioVolume("soothing_train_moving", 0)
~ FadeAudioVolume("soothing_train_moving", 1, 3)
~ FadeBackground("passenger_depot", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Main Passenger Car - Evening, Day 14: The train stops again. Passengers eat quietly. Heidi and Cooper whisper near the locomotive cab door. Bobby, nearby, overhears.

~ FadeAudioVolume("soothing_train_moving", 0.3, 3)
Captain, I’m sorry for not realizing sooner. The tension, the villagers’ trust, this mess is on me. #speaker=Cooper #left_portraits=heidi_half #right_portraits=cooper_half #voice=day_7_cooper_7.7_captain_i'm_sorry_for_not_realizing_sooner #subtext=Low, guilty

Don’t beat yourself up. We knew the risk. It was bound to happen. #speaker=Heidi #left_portraits=heidi_half #right_portraits=cooper_half #voice=day_7_heidi_7.9_don't_beat_yourself_up #subtext=

Yeah, but still… #speaker=Cooper #left_portraits=heidi_half #right_portraits=cooper_half #voice=day_7_cooper_7.8_yeah_but_still #subtext=Defeated

Capital cronies, covering for each other. #speaker=Bobby #left_portraits=heidi_half #right_portraits=cooper_half #voice=day_7_bobby_7.8_capital_cronies #subtext=Muttering, loud enough to hear

Heidi and Cooper turn, sensing Bobby’s lingering anger. He glares, then looks away, refusing to engage. Heidi sighs, rubbing her temple, trumpet at her side. #left_portraits=heidi_half #right_portraits=cooper_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Main Passenger Car - Evening: Heidi approaches Bobby, who sits in a corner, arms crossed, staring out the window, anger simmering. Her steps are hesitant, trumpet in hand.

Bobby, can we talk? Just you and me. #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.10_bobby_can_we_talk #subtext=Softly

Bobby ignores her, turning his head away. Passengers glance over, sensing tension. #center_portraits=heidi_half

Please, Bobby. I know you’re mad. Let’s sort this out. #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.11_please_bobby #subtext=Softer, insistent

Bobby stays silent, jaw tight. Heidi raises her trumpet with a mischievous glint, pretending to blow. #center_portraits=heidi_half

Don’t! People are resting! Fine, I’ll come, just put that damn thing down. #speaker=Bobby #center_portraits=bobby_half #voice=day_7_bobby_7.9_don't_people_are_resting #subtext=Startled, grabbing her arm

Heidi lowers the trumpet, her ruse working better than expected. Bobby follows reluctantly to the command car. The door shuts, muffling the main car murmurs. #center_portraits=bobby_half

~ StopAudio("soothing_train_moving")
~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("command_car_color", 3, false)
~ Delay(3)
~ LoopAudio("insided_train")
~ ChangeScene("Dialog")

Bobby, I’m sorry for lying about our situation. I thought I was protecting everyone, but I misjudged. Our plan will get us to safety, my crew will handle wood-gathering and anything else. You and the villagers don’t need to lift a finger. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_7_heidi_7.12_bobby_i'm_sorry_for_lying #subtext=Sincere

Tch, ‘don’t lift a finger.’ #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_7_bobby_7.10_tch_don't_lift_a_finger #subtext=Frowning, scoffing

You’ve all been through enough. Let us take the load. We’ll keep you safe. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_7_heidi_7.13_you've_all_been_through_enough #subtext=Earnest

Bobby’s face reddens, fists clenching. He steps closer, voice rising. #left_portraits=heidi_half #right_portraits=bobby_half

You don’t get it, do you? You’re a lousy leader, Heidi! Your city ways don’t fit us. Us villagers work together to fix problems whenever we can. One moment you see us as tools, the next as baggage, dead weight to drag to the capital. That’s why you hid the coal shortage, you think we’re too weak to handle it! We’re not like your buddies from the capital! #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_7_bobby_7.11_you_don't_get_it_do_you #subtext=Furious

His shout echoes, startling main car passengers. Heidi freezes, eyes wide. Bobby turns around ready to storm off. #left_portraits=heidi_half

Bobby, wait. I need your help. #speaker=Heidi #left_portraits=heidi_half #voice=day_7_heidi_7.14_bobby_wait #subtext=Urgent

Her words cut through, recognizing her mistake, a cultural gap her training missed. #left_portraits=heidi_half

Bobby freezes, hand on the door, turning slowly, skeptical. Passengers whisper, overhearing through thin walls. #left_portraits=heidi_half

I was wrong. I thought sparing you work was helping, but you’re not baggage. All of you are tougher than those from the capital. I wrongly relied on our training alone. Help me fix this, not just now, but all the way to the capital, together. #speaker=Heidi #left_portraits=heidi_half #voice=day_7_heidi_7.15_i_was_wrong #subtext=Humble

Why should we trust you now? #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_7_bobby_7.12_why_should_we_trust_you_now #subtext=

“I’m not asking you to trust me, I’m asking you to guide me. You know me by now, Bobby. I’m strict on protocol. If the capital doesn’t understand the strength of villagers, I reflect their mistakes. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_7_heidi_7.16_i'm_not_asking_you_to_trust_me #subtext=Dryly teasing

Heidi intuition allow her to leverage Bobby’s disdain for the capital, refocusing the energy in the room toward connecting both over shared frustation, instead of pointing the anger toward each others. #left_portraits=heidi_half #right_portraits=bobby_half

I’m self-aware enough to realize when the capital strategy doesn’t align with our current situation. I misjudged everyone’s eagerness to help, and more so misjudged how mentally strong everyone truly is. That’s why I need you now. We should work together, and then I can report this to the capital, so they don’t make the same mistake in the future. That’s only possible if you and I work together though. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_7_heidi_7.17_i'm_self_aware_enough #subtext=

Bobby studies her, then nods slowly, his anger easing but not gone. They understand what must be done. #left_portraits=heidi_half #right_portraits=bobby_half

~ ChangeScene("Blank")
~ FadeAudioVolume("insided_train", 0,3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("insided_train")
~ FadeBackground("passenger_depot", 3, false)
~ LoopAudio("soothing_train_moving")
~ SetAudioVolume("soothing_train_moving", 0.3)
~ ChangeScene("Dialog")

Main Passenger Car: Heidi and Bobby stand before everyone. Silence ensue.

I have an urgent update. First, an apology again about us lying to you. Bobby and I had a conversation back there as you might have heard. Bobby showed me I was wrong to do everything myself, making you feel powerless, as well as questioning your mental fortitude. That led to my lie about the supplies, which worsened things. Had I seen your willingness to help sooner, this wouldn’t have happened. I’m sorry and ask your forgiveness. Moving forward, Bobby and I have a plan… #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.18_i_have_an_urgent_update #subtext=

She pauses, mischievous. #center_portraits=heidi_half

I will work you all hard, sick or not. I’ll recreate the glorious 19th century working conditions; the children will yearn for the mines once more. Everyone will work until they pass out. Worry not, for it is patriotic work. For God, family, and country, our bodies will suffer for a greater purpose than our own. #speaker=Heidi #center_portraits=heidi_half #voice=day_7_heidi_7.19_i_will_work_you_all_hard #subtext=

Hey, nobody said about that extra stuff! #speaker=Bobby #center_portraits=heidi_half,bobby_half #voice=day_7_bobby_7.13_hey_nobody_said_any #subtext=Shocked

Heidi raises her trumpet, teasing to blow it once more. Bobby leans over, trying to grab it. She blocks him, pretending to blow. Their antics draw chuckles, lifting the mood and restoring some trust. #center_portraits=heidi_half,bobby_half

~ FadeBackground("black", 3, false)

That night, Bobby and Heidi devise a plan. Bobby picks a wood-gathering crew, himself, and a few other villagers. He schools them on tree selection and chopping, his logger’s knowledge sharp. The weather might ease tomorrow, enough for logging, though the cold will chill bones.

~ FadeBackground("black", 5, false)

// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===
// === End of Chapter 7 ===

~ ChangeScene("Blank")
~ ChangeScene("Title")

Chapter 8 Day 15\\n<>
Part 1: Log and Loaded Testing

~ ChangeScene("Blank")
~ LoopAudio("soothing_train_moving")
~ ChangeScene("Comic")

Second Passenger Car - Early Morning: The train roars through the Alaskan wilderness, a mixed forest coming into view. The blizzard from the previous day eases slightly, leaving a crisp and light snow. The crew huddles in the spacious second car, reviewing the plan, axes in hand, ready for a dash into the cold. #image=ch8_pg1_color #duration=15

The crew steadies for a critical wood-gathering mission, their unity tested by frostbite’s risk and the forest’s promise.

~ FadeAudioVolume("soothing_train_moving", 0.3, 2)

We’re closing in on a good spot soon. Frostbite’s a severe risk, so move fast, in and out. If the weather shifts or you feel too cold, return immediately. Better to live and fight another day. #speaker=Heidi #voice=day_8_heidi_8.1_were_closing_in_on_a_good_spot #subtext=Standing firm

Let’s review to ensure everyone knows their role. We’re targeting two types: birch and spruce. Ignore the rest. Birch trees are white with papery, peeling bark. Aim for ones without so many green leaves, which would let you know it’s dry wood. Spruce trees are cone-shaped, with needle-like leaves and scaly bark. I’m sure everyone here knows what one looks like. We don’t have time to dry green wood, so speed is key. #speaker=Bobby #voice=day_8_bobby_8.1_let's_review_to_ensure #subtext=Determined

Prioritize deadfall or snags if you find them. If we don’t need to cut, avoid it. #speaker=Heidi #voice=day_8_heidi_8.2_prioritize_deadfall_or_snags #subtext=Chiming in

You heard the boss lady. Now, cutting, forget the notch types I mentioned last night, conventional, Humboldt, whatever. We’re using one style: open-face notch. You’ve seen it on TV, two angled cuts, one down, one up, forming a V, about 70 to 90 degrees. Cut a quarter into the tree. Then, make a back cut, straight across, one to two inches above where the notch meets, from the opposite side. Don’t rush it too much and risk a tree falling wrong on top of you. Choose open, flat ground, and never a slope. It’s a lot to take in, but basically just cut like what you see on TV and don’t get caught under one. Clear? #speaker=Bobby #voice=day_8_bobby_8.2_you_heard_the_boss_lady #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 1, false)
~ Delay(1)
~ FadeBackground("passenger_depot", 2, false)
~ Delay(2)
~ ChangeScene("Dialog")

We’re bringing back trees, not bodies, unless your want to become fuel for the firebox. #speaker=Heidi #center_portraits=heidi_half #voice=day_8_heidi_8.3_we're_bringing_back_trees #subtext=Dryly

Got the gist. #speaker=Man1 #center_portraits=heidi_half #voice=day_8_man1_8.1_got_the_gist #subtext=

Seems simple enough. #speaker=Man2 #center_portraits=heidi_half #voice=day_8_man_8.1_seems_simple_enough #subtext=

The men nod, confidence mixed with uncertainty. They stand in the second car, axes held safely, as the train slows to a stop.

~ ChangeScene("Blank")
~ StopAudio("soothing_train_moving")
~ PlayAudio("steam_train_stopping")
~ FadeBackground("black", 03, false)
~ Delay(15)
~ PanBackground("ch8_pg2_color", 7, false)
~ ChangeScene("Dialog")

~ PlayAudio("metal_door")
~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0.7)
Bobby grabs the door handle, takes a deep breath, and yanks it open. Frozen air rushes in, pushing them back, but their resolve holds.

~ LoopAudio("running_fast_snow")
GO, GO, GO! Remember to cut logs into two-to-three-foot pieces you can drag back! #speaker=Bobby #voice=day_8_bobby_8.3_go_go_go #subtext=

~ ChangeScene("Blank")
~ FadeBackground("alaska_forest_bobby", 2, false)
~ ChangeScene("Dialog")

The crew steps into the forest, boots crunching snow. Bobby scans the trees with a logger’s eye, leading to a stand of birch, their white bark gleaming against gray spruce. As he nears one, he scrapes a tree’s bark, confirming it’s peeling and dry.

~ FadeAudioVolume("running_fast_snow", 0, 3)
This one’s good. Watch, then find your own tree! #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.4_this_one's_good #subtext=

~ StopAudio("running_fast_snow")
~ PlayAudio("bobby_tree_cutting_2")
He demonstrates an open-face notch, each angled hit precise, stopping short to save time.

Like this, a quarter in, as I said. Work in pairs: one cuts, one watches for the tree’s fall. Swap if tired. We don’t got all day! #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.4.1_like_this #subtext=

The birch stand hums with purpose. Pairs call out; peeling bark; solid bases; sparse canopies. Bobby corrects, his voice sharp. Others target spruce, their needle-covered branches dusted with snow. Some venture slightly deeper for deadfall and snags, war remnants that save cutting time.

Found some! A bunch over here! #speaker=Villager1 #voice=day_8_villager1_8.1_found_some #subtext=

Villagers rush toward the voice. The forest yields birch, spruce, and deadfall, testing endurance. The crew’s hands blister, but spirits soar under Bobby’s guidance.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("alaska_forest_bobby", 10, false)
~ LoopAudio("bobby_tree_cutting")
~ ChangeScene("Dialog")

Mixed Forest: Several long minutes has pass, the air bites at a near-20°F, snow dusting the ground. Axes echo and shouts ring through the forest, half a kilometer from the train’s roaring firebox. The crew stands among felled birch and spruce, axes gripped tightly. A pile of burlap sacks, crates, blankets, rope, and twine lies nearby for makeshift drags.

The crew must limb and buck trees into manageable logs, then haul them to the train. With no sled, Bobby’s ingenuity turns supplies into a drag system. Every cut and knot brings them closer to warmth.

~ StopAudio("bobby_tree_cutting")

Everyone should almost have a tree by now. Just- #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.5_everyone_should_have_a_tree #subtext=Commanding

Waaaa! What in the world are you doing here? You scared the daylight out of me! #speaker=Bobby #center_portraits=Heidi_half #voice=day_8_bobby_8.6_waa_what_in_the_world #subtext=Scrambling up, flustered

He turns, startled, falling as Heidi appears behind him. #center_portraits=Heidi_half

What do you mean? I’ve been here the whole time. #speaker=Heidi #right_portraits=heidi_half #voice=day_8_heidi_8.4_what_do_you_mean #subtext=Calm

That’s not what I asked. You don’t have the build for cutting trees. #speaker=Bobby #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_bobby_8.7_that's_not_what_i_ask #subtext=Dusting off, annoyed

Not cutting, but I’m here for emergencies, like if a tree crushes you. I’d need to check if the tree’s hurt. #speaker=Heidi #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_heidi_8.5_not_cutting_but_i'm_here #subtext=

Her dry humor lands, at least in her mind. #left_portraits=bobby_half #right_portraits=heidi_half

Aaargh, I don’t have time for this. #speaker=Bobby #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_bobby_8.8_aargh_i_dont_have_time #subtext=

Give me a task, Bobby. Like we agreed, teamwork from now on. Everyone helps. #speaker=Heidi #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_heidi_8.6_give_me_a_task_bobby #subtext=

Bobby hesitates, nearly waving her off, but recalls his push for unity. #left_portraits=bobby_half #right_portraits=heidi_half

Fine. You’ve got that shovel, clear a path ahead. The snow’s deep; a trail will ease hauling. #speaker=Bobby #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_bobby_8.9_fine_you've_got_that_shovel #subtext=

Yes, sir, task noted. #speaker=Heidi #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_heidi_8.7_yes_sir_task_noted #subtext=Determined, saluting

Wait, why do you have a shovel? #speaker=Bobby #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_bobby_8.10_wait_why_do_you_have_a_shovel #subtext=

As mentioned earlier, for emergencies. Like burying you if a tree falls. #speaker=Heidi #center_portraits=heidi_half #voice=day_8_heidi_8.8_as_mentioned_earlier #subtext=Direct

You little rasc- #speaker=Bobby #center_portraits=heidi_half #voice=day_8_bobby_8.11_you_little_rasc #subtext=

I understand as a man, you might find it hard to resist prolonging a conversation with a young, beautiful lady like me, but we should focus on the task at hand first. Let’s end this conversation for now, once we reach the capital, you can pay for dinner. Goodbye. #speaker=Heidi #center_portraits=heidi_half #voice=day_8_heidi_8.9_i_understand_as_a_man #subtext=

~ PlayAudio("snowy_footstep")

She turns, starting the trail, ignoring Bobby’s protests.

Hey, come back! Stop making up weird stuff! #speaker=Bobby #voice=day_8_bobby_8.12_hey_come_back #subtext=Flustered

His yells fade as Heidi works ahead, deliberately ignoring him.

Goddammit, that girl… Where was I? Those with logs ready, listen up! Limb and buck: cut off branches cleanly, don’t nick the trunk. Then cut into two-to-three-foot logs. Done right, they’re easy to haul. Close enough is good enough right now. #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.13_goddammit_that_girl #subtext=To the crew, refocusing

~ ChangeScene("Blank")
~ FadeBackground("black", 1, false)
~ ChangeScene("Dialog")

Minutes later...

~ ChangeScene("Blank")
~ FadeBackground("alaska_forest_bobby", 01, false)
~ LoopAudio("bobby_tree_cutting_2")
~ ChangeScene("Dialog")

Bobby demonstrates, swinging his axe in short, downward arcs. A spruce branch falls cleanly, the trunk smooth.

~ SetAudioVolume("bobby_tree_cutting_2", 0.4)
Short swings, feet wide for balance! #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.14_short_swings_feet_wide_for_balance #subtext=

Bobby spots a villager swinging wildly, rushing over. #center_portraits=bobby_half

Hold up! You cutting a log or someone’s head? Slow down, short, controlled swings. Stand like this: knees bent, weight forward. #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.15_hold_up_you_cuttinga_log_or #subtext=

~ PlayAudio("bobby_tree_cutting_2")
He demonstrates, clipping branches cleanly. The villager mimics, cuts smoothing. The crew adopts the stance, limbing faster.

The crew finishes, stacking dozens of two-to-three-foot logs beside kindling piles. They wipe sweat, grinning at the orderly stacks.

~ ChangeScene("Blank")
~ StopAudio("bobby_tree_cutting_2")
~ FadeBackground("black", 4, false)
~ Delay(4)
~ PlayAudio("bobby_tree_cutting")
~ FadeBackground("alaska_forest_mountain", 8, false)
~ Delay(4)
~ ChangeScene("Dialog")

Mixed Forest: Over an hour has past, the crew stands near log stacks, eyeing burlap sacks, crates, blankets, rope, and twine for makeshift drags. The train’s silhouette looms half a kilometer away.

Two-to-three-foot logs, heavy with their width and number, demand ingenuity. Bobby’s plan turning train supplies into lifelines.

Those hauling, get ready. No top of the line sled out here, but we’ve got these: sacks, crates, and blankets for drags. Build them sturdy to keep the wood dry. Half a kilometer’s to the train gonna be tough. Haul about three logs each, two people pulling, that shouldn’t strain you too much or break the drag. Don’t overdo it or you’ll end up getting left behind. Each drag should be about five to six feet, so stack neatly. #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.16_those_hauling_get_ready #subtext=Commanding

He points to Heidi’s snowy path ahead. #center_portraits=bobby_half

The drags take shape: burlap and crate, blanket-lined, rope-tied. Heidi’s trail ensures a clear route. Pairs load logs, tying them carefully, and begin hauling. Snow tugs at the drags, testing coordination.

Keep the pace steady, lean in. If it sticks, check knots or shift the load! Now, PULLLLLL! #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.17_keep_pace_steady_lean #subtext=Grunting

A burlap drag snags, its rope loosening. A member quickly reties it tightly, and it moves again like new. Another crate drag tips; a villager rushes over to help balance it.

~ ChangeScene("Blank")
~ FadeAudioVolume("cold_strong_wind", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("cold_strong_wind")
~ LoopAudio("winter_wind")
~ SetAudioVolume("winter_wind", 0.4)
~ FadeBackground("cover_beside_train_color", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Several minutes later: Heidi now stands at the base of the train. Slowly but surely, she begins to see the logging crew on the horizon.

Farin, come out for a minute. #speaker=Heidi #voice=day_8_heidi_8.10_farin_come_out_for_a_minute #subtext=Opening the train door

Yes Captain! What is it? Should I get more people to help out? #speaker=Farin #voice=day_8_farin_8.1_yes_captain_what_is_it #subtext=

No, they’re not too far away now. I would like us to play something to maybe boost their morale for the home stretch. #speaker=Heidi #voice=day_8_heidi_8.11_no_they're_not_too_far #subtext=

Anything in particular, Captain? #speaker=Farin #voice=day_8_farin_8.2_anything_in_particular #subtext=

Hmm, let’s play our anthem. Captain Olga wrote it specifically for this type of scene. Love, hate, and unity in question, but in the end we overcome it all. I think it’s the perfect song for us. I’m sure even Bobby will get sentimental hearing it. I’ll play and you sing. #speaker=Heidi #voice=day_8_heidi_8.12_hmm_let's_play_our_anthem #subtext=

Absolutely Captain! I’m ready whenever you are! #speaker=Farin #voice=day_8_farin_8.3_absoutely_captain #subtext=

Heidi and Farin stand still, gather their composure, then Heidi plays “The Final Day” on her trumpet, its uplifting notes ringing across the sky. Farin's voice echoes along the path; combined, it pushes against the cold, dense air. The crew’s hands blister, breaths clouding, but they move as one, Bobby’s voice guiding, the scene a snapshot that can only be described using the word triumphant.

~ FadeBackground("black", 3, false)
~ StopAudio("winter_wind")
~ Delay(3)
~ PlayAudio("the_final_day_audacity_edit_latest_stereo")
~ PanBackground("ch8_pg3_color", 70, false)
~ Delay(70)
~ PanBackground("ch8_pg5_color", 70, false)
~ Delay(70)
~ PanBackground("ch8_pg4_color", 70, false)
~ Delay(70)
~ FadeBackground("ch8_pg6_color", 4, false)
~ Delay(93)

What’s that sound? #speaker=Man1 #voice=day_8_man1_8.2_what's_that_sound #subtext=Stopping to listen

Isn’t that the railroad anthem? I remember hearing it a few years back. #speaker=Man2 #voice=day_8_man2_8.2_isn't_that_the_railroad #subtext=

Sounds a lot better than I remember. #speaker=Villager1 #voice=day_8_villager1_8.2_sounds_a_lot_better #subtext=Grunting while pulling

~ ChangeScene("Blank")
~ Delay(303)

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("ch_8_train", 8, false)
~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0.4)
~ ChangeScene("Dialog")

Eventually the crew reaches the train, unloading logs beside the firebox car. They stack neatly, sweat steaming off coats. Everyone gasping for air, bent hands on knee. Bobby inspects, nodding.

Whew, that was some nice playing you did there. That actually sounded half decent. They should just replace the whole anthem with that instead. I highly doubt anyone want to sing under the old one anymore after what happened. #speaker=Bobby #center_portraits=bobby_half #voice=day_8_bobby_8.18_whew_that_was_some_nice_playing #subtext=Proud

Captain Olga would be filled with joy to hear you kind words. As for replacing the old anthem with this one. No need for that. No one knew the original anthem to begin with. Someone didn’t think it through when they chose it as the state song. It seems they had forgotten Alaska is known for rugged terrain, and hunting delicious innocent game. The man of Alaska I’m sure didn’t hate it, but I highly doubt any of them want to be caught singing it. It works best for women and children. Perhaps that is why the man Alaska are so emotionally starve like you Mr. Bobby. Do you wish to sing the old anthem aloud? I promise I will not judge… #speaker=Heidi #center_portraits=heidi_half #voice=day_8_heidi_8.13_captain_olga_would_be_filled #subtext=

Why you- #speaker=Bobby #center_portraits=heidi_half #voice=day_8_bobby_8.19_why_you #subtext=

Much. #speaker=Heidi #voice=day_8_heidi_8.14_much #subtext=Finishing up her judgement

... #speaker=Bobby #center_portraits=bobby_half #subtext=Resisting

Clean work, everyone! These logs will burn hot and long. Let’s get the rest, two more trips! #speaker=Bobby #left_portraits=bobby_half #voice=day_8_bobby_8.20_clean_work_everyone #subtext=Turning around to ignore Heidi

No, Bobby, this is enough for now. The weather could shift, and we can’t keep going back. We have plenty of coal left; these logs are just to supplement our current supply. Forests line the route, we can gather more later. Not everyone is in top health. We still need to cut the logs smaller to put on the car, which consume even more time. #speaker=Heidi #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_heidi_8.15_no_bobby_this_is_enough #subtext=

It’s fine, we villagers are tough- #speaker=Bobby #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_bobby_8.21_it's_fine,_we_villagers_are_tough #subtext=

You’ve done well, sir. Your task now is to cut these smaller for the cart. Your cooperation’s appreciated, let’s keep this unity strong. #speaker=Heidi #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_heidi_8.16_you've_done_well_sir #subtext=Saluting, firm but playful

Bobby sighs, understanding Heidi’s stance to protect the crew while maintaining collaboration. #left_portraits=bobby_half #right_portraits=heidi_half

Alright, everyone, cut them smaller to stack on the train! #speaker=Bobby #left_portraits=bobby_half #right_portraits=heidi_half #voice=day_8_bobby_8.22_alright_everyone_cut_them_smaller #subtext=

As Bobby was giving command and doing his share of the task, he saw Tim and Sara approach the window waving from a few car up.

Hey Mr. Bobby! #speaker=Tim #voice=day_8_tim_8.1_hey_mr_bobby #subtext=Opening up the window slightly

~ PlayAudio("running_fast_snow")
Hey, what are you two doing! And you, weather dangerous, aren't you supposed to be recovering? #speaker=Bobby #right_portraits=bobby_half #voice=day_8_bobby_8.23_hey_what_are_you_two #subtext=Rushing a few step closer toward their window

I’m feeling better! Ms. Olivia said I can say hi really fast! #speaker=Tim #left_portraits=tim_half #right_portraits=bobby_half #voice=day_8_tim_8.2_i'm_feeling_better #subtext=Smiling

Fine, but hurry up and close that window before you get yourself and everyone else sick! #speaker=Bobby #right_portraits=bobby_half #voice=day_8_bobby_8.24_fine_but_hurry_up #subtext=

Tim and Sara closed the windows with a smile, the scene a few days ago of the adult arguing now gone, replace by everyone joining forces.

The drags: burlap, crate, blanket-lined, have turned scarcity into strength. Bobby’s leadership, Heidi’s guidance, and the crew’s grit stock the train for the journey ahead.

~ FadeBackground("black", 3, false)

~ FadeBackground("black", 4, false)

// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===
// === End of Chapter 8 ===

~ ChangeScene("Blank")

~ ChangeScene("Title")

Chapter 9 Day 16-18\\n<>
Merger and Unity

~ ChangeScene("Blank")
~ FadeBackground("locomotive_interior_color", 4, false)
~ LoopAudio("normal_train_moving")
~ FadeAudioVolume("normal_train_moving", 1, 3)
~ ChangeScene("Dialog")

Day 16: Locomotive - Dawn: The train sits stopped in the Alaskan wilderness, a strong windstorm gusting at 30-40 mph, rattling frosted windows. The firebox burns with intensity, its crackle faint against the howling wind. Heidi and Samson stand outside, inspecting the engine, coats dusted with snow. A loud crack echoes, signaling disaster.

The train, a lifeline through Alaska’s frozen heart, falters after days of burning extra wood. A cracked cylinder and piston threaten to strand them, the wind screaming like a banshee. Heidi’s leadership faces its toughest test.

Samson kneels by the engine, lantern casting shadows on a jagged crack in the cylinder and piston. Heidi, who peers over his shoulder, grimaces.

~ FadeAudioVolume("normal_train_moving", 0.3, 2)

It’s bad, Captain. Uneven heat from wood and coal might have cracked the cylinder and took the piston with it. We’re not moving like this. #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half #voice=day_9_samson_9.1_it's_bad,_captain #subtext=Gruff, shivering

Looks like gathering all that wood backfire on us. We even ended up making extra room inside the car for all that wood. I’m really glad we didn’t gather more, but that doesn’t change our current situation. Looks like this was a miscalculation on my part. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half #voice=day_9_heidi_9.1_looks_like_gathering_all_that_wood #subtext=Gripping her trumpet, eyes narrowing

No need to beat yourself up, Captain. We’ve been running into one problem after another, and the weather hasn’t been kind either. The firebox has been burning nonstop. It’s a miracle it lasted this long. Your plan to gather wood was our best bet for emergencies. Even without the wood, I reckon something was going to happen regardless. #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half #voice=day_9_samson_9.2_no_need_to_beat_yourself #subtext=

Let’s get back inside and round everyone up. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half #voice=day_9_heidi_9.2_lets_get_back_inside #subtext=

~ ChangeScene("Blank")
~ FadeAudioVolume("normal_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("normal_train_moving")
~ LoopAudio("soothing_train_moving")
~ FadeBackground("passenger_depot", 3, false)
~ ChangeScene("Dialog")

Scene: Main Passenger Car: Passengers huddle in blankets, faces tense from the abrupt stop. The car is dimly lit, coal heater glowing faintly. Cooper stands by the door. A knock prompts him to open it urgently. Heidi enters, Samson behind her.

~ FadeAudioVolume("smooth_train_moving", 0.3, 3)
Olivia and Farin rush to Heidi, seeking answers.

How is it, Captain? Anything major? #speaker=Olivia #right_portraits=olivia_half,farin_half #voice=day_9_olivia_9.1_how_is_it_captain #subtext=

One thing after another. Please say you’ve got good news. #speaker=Farin #right_portraits=olivia_half,farin_half #voice=day_9_farin_9.1_one_thing_after_another #subtext=

Sadly I don’t have good news. Gather everyone’s attention. We promised the villagers honesty from now on regarding any situation that might arise; we’ll keep to that promise. #speaker=Heidi #left_portraits=heidi_half #right_portraits=olivia_half,farin_half #voice=day_9_heidi_9.3_sadly_i_dont_have_good_news #subtext=Shaking her head

Yes, Captain! #speaker=Olivia,Farin #center_portraits=olivia_half,farin_half #voice=day_9_farin_olivia_9.2_yes_captain #subtext=In unison

They direct passengers’ attention to Heidi, a familiar task. Villagers cooperate, anxiously awaiting news.

I promised we’d be upfront, so here it is. Our piston and cylinder are cracked, grim news sadly. We’re not moving. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.4_i_promised_wed_be_upfront #subtext=Steady

Does that mean we’ll freeze? What’s next? #speaker=Villager10female #center_portraits=heidi_half #voice=day_9_villager10female_9.1_does_that_mean #subtext=Worried

If we can help, just say so. #speaker=Villager10male #voice=villager10male_10.1_if_we_can_help #subtext=

Did they cut the budget on the train too? While we’re at it, how about throwing a polar bear on the track. Just when we had some momentum, it gets toss out the window. #speaker=Bobby #center_portraits=bobby_half #voice=day_9_bobby_9.1_did_they_cut_the_budget #subtext=Grumbling

To address some concerns: we won’t freeze just yet. The cylinder’s separate from the heating ventilation system, so we’ll stay warm with wood and coal for several days. We can harvest more wood when the weather allows. Cooper, food update? #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.5_to_address_some_concerns #subtext=

Plenty left, Captain. Four to five days, but stretchable if needed. #speaker=Cooper #center_portraits=cooper_half #voice=day_9_cooper_9.1_plenty_left_captain #subtext=

Our food and heat are stable, giving us time, but we need to improvise. This is an emergency situation, but I ask that we stay calm, it’s needed now more than ever. Here is what we’ll need to do. When the weather improves, we’ll build an outside fire for a smoke signal, and I’ll play my trumpet as a second signal. Neither is going to save us as we’re the last train on the way back to the capital. However, our lateness so far should alert HQ to send for help. With the extra logs lying around and the ability to gather more, we might be able to last long enough for help to spot us. Samson and I will try patching the engine with epoxy. It’s a long shot, but worth a try. #speaker=Heidi #center_portraits=heidi_half #voice= #subtext=

Finally, because we are in a dire situation, a last resort plan will be needed. We need to form a trek team to head to the nearest town, miles away, when the weather eases. It’s dangerous, meaning whoever is going will be putting themselves in extreme danger. They can wait for an upcoming train there and relay our situation. It’s our best solution for now. The people staying will do whatever they can to maintain warmth and nourishment. We can’t risk forcing everyone to take such a huge risk. Therefore since my crew was trained for this type of endurance test, we’ll go to maximize success. This is not to dismiss your help, but we are better suited for this. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.6_our_food_and_heat_are_stable #subtext=

Hold up. Your training’s fine, but we villagers, live in this type of cold daily. Isn’t the capital’s warmer than here? This isn’t a race, it’s surviving a cold, which we have as much if not more experience with. You might have some training, but for us, this is just another day. #speaker=Bobby #center_portraits=bobby_half #voice=day_9_bobby_9.2_hold_up #subtext=Firm

He’s right. Right now we got lots of bodies who can endure the cold but very few people who can lead. Let some of us join so you can leave a few more of your crew behind. #speaker=Villager7male #center_portraits=heidi_half #voice=day_9_villager7male_9.1_he's_right #subtext=

Your reasoning surpasses my own. Thank you, I will take you up on that offer. Now isn’t the time to debate help, let us maximize our survival using all able bodies. New plan: Cooper and Samson will lead a trek with five volunteers, seven total. Equip lightly for the nearest town this afternoon. Find help or wait for a passing train. They haven’t fully started reconstruction on the next town yet, if they happen to spot people there, they will stop for you. Bobby will stay to manage the logging crew since it will be essential to keep the train heated. I’ll stay here with Farin and Olivia to watch over daily routines so we can stretch our supplies until help arrives. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.7_your_reasoning_surpasses_my_own #subtext=

Solid plan, Captain. #speaker=Cooper #cener_portraits=heidi_half #right_portraits=cooper_half,samson_half #voice=day_9_cooper_9.2_solid_plan_captain #subtext=

Understood mam. #speaker=Samson #cener_portraits=heidi_half #right_portraits=cooper_half,samson_half #voice=day_9_samson_9.3_understood_mam #subtext=

Who wants to volunteer? #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.8_who_wants_to_volunteer #subtext=

Several men raise their hands, confident in their resilience. #center_portraits=heidi_half

Olivia, check their health and pick the ones you think are the healthiest. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.9_olivia_check_their_health #subtext=

Yes, Captain! Those with hands raised, follow me. Men aged 25-35, line up first. #speaker=Olivia #right_portraits=olivia_half #voice=day_9_olivia_9.3_yes_captain_those_with_hands #subtext=

She begins examinations. Cooper and Frank rush to prepare gear.

Loud chatter could be heard, some panicking slightly, others devising backup plans, the train now filled with talk about how best to survive

Captain Heidi, can we help out? #speaker=Sara #center_portraits=sara_half,tim_half #voice=day_9_sara_9.1_captain_heidi #subtext=Raising her hand

I want to help out too! I’m feeling much better! #speaker=Tim #center_portraits=sara_half,tim_half #voice=day_9_tim_9.1_i_want_to_help #subtext=

As of right now, please save your strength. I have an important task for you two later. If you don’t, I’ll be very disappointed if you’re too weak to do it when I summon you later. #speaker=Heidi #center_portraits=sara_half,tim_half #voice=day_9_heidi_9.10_as_of_right_now_please_save #subtext=

Tim and Sara looked at each other with wide eyes, excited to know what that task will be. Scared they might have enough energy for this mysterious important task, they put a finger up to their lips, silencing each making sure no amount of energy is wasted for the important task ahead. #center_portraits=sara_half,tim_half

Farin, can you gather everyone’s attention for a bit. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.11_farin_can_you_gather #subtext=

Everyone, listen up! Captain Heidi has a quick message for everyone! Please, just for a bit, thank you! #speaker=Farin #center_portraits=farin_half #voice=day_9_farin_9.3_everyone_listen_up #subtext=Gathering attention again

Thank you, Farin. I just want to put in a few last words. I would like to thank you all again for trusting us. Let’s keep working together and get through this ordeal. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.12_thank_you_farin_i_just_want #subtext=

~ PlayAudio("crowd_clapping")
Murmurs turn to claps, then light cheers. #center_portraits=heidi_half

It’s mutual trust. You kept your promise to be honest with us; we’ll show you we can handle any plan you can come up with. #speaker=Mara #center_portraits=mara_half #voice=day_9_mara_9.1_it's_mutual_trust #subtext=

She’s right. The Lord will protect us, but we must also do our part. #speaker=Arthur #center_portraits=arthur_half #voice=day_9_arthur_9.1_she's_right_the_lord #subtext=

~ ChangeScene("Blank")
~ FadeAudioVolume("soothing_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("soothing_train_moving")
~ LoopAudio("cold_strong_wind")
~ ChangeScene("Dialog")

Heidi steps to the rear platform, where the megaphone awaits. The wind pounds the train’s steel exterior, demanding shelter. She plays, its notes piercing the storm as the signal fly into the sky.

Hmm, perhaps something with more wings this time.

~ ChangeScene("Blank")
~ StopAudio("cold_strong_wind")
~ FadeBackground("rear_platform", 20, false)
~ PlayAudio("winter_dew_final")
~ SetAudioVolume("winter_dew_final", 0)
~ FadeAudioVolume("winter_dew_final", 1, 5)
~ Delay(193)

~ ChangeScene("Blank")
~ SetAudioVolume("cold_strong_wind", 0)
~ FadeAudioVolume ("cold_strong_wind", 1, 3)
~ PlayAudio("cold_strong_wind")
~ SetAudioVolume("steam_train_full_moving", 0)
~ FadeAudioVolume("steam_train_full_moving", 1, 4)
~ PlayAudio("steam_train_full_moving")
~ ChangeScene("Dialog")

A faint, distant trumpet responds, swallowed by wind—Jean, miles away now.

I can barely hear them. That’s good, it looks like they are back on track and moving again. May this strong wind help carry them back to the capital. #speaker=Heidi #voice=day_9_heidi_9.13_i_can_barely_hear_them #subtext=

~ ChangeScene("Blank")
~ FadeAudioVolume("cold_strong_wind", 0, 3)
~ FadeAudioVolume("steam_train_full_moving", 0, 3)
~ FadeBackground("Black", 3, false)
~ Delay(3)
~ StopAudio("cold_strong_wind")
~ StopAudio("steam_train_full_moving")
~ FadeBackground("passenger_depot", 3, false)
~ LoopAudio("soothing_train_moving")
~ ChangeScene("Dialog")

Afternoon: Main Passenger Car: Hours pass, light brightening despite 0°F. The wind weakens, snow dusting the ground. Passengers eat, anxious but hopeful.

~ FadeAudioVolume("smooth_train_moving", 0.3, 1)
Double-check your gear. Line up for Samson and Cooper to inspect baggage. There’s no turning back for forgotten items. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.14_double_check_your_gear #subtext=

The crew works like a village, commands layered with cheers, mirroring soldiers preparing for battle.

It feels like the warmest day yet, call it summer if you must, at least compared to the previous days. God’s on our side today; may His strength guide you, and His peace protect you, and His wisdom lead you to safety. #speaker=Arthur #center_portraits=arthur_half #voice=day_9_arthur_9.2_it_feels_like_the_warmest #subtext=Cheerful

~ PlayAudio("metal_door")
The doors open. Samson, Cooper, and five volunteers step off, their baggage light for the trek. Each looks eager, hope driving them.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(7)
~ StopAudio("soothing_train_moving")
~ PlayAudio("jean_trumpet_ch9")
~ ChangeScene("Dialog")

A sharp trumpet note cuts through the air, its note clear as the sky, it’s unmistakable who it’s from. Everyone freezes in silence.

That’s Jean… half a mile, maybe less. #speaker=Heidi #left_portraits=heidi_half #voice=day_9_heidi_9.15_thats_jean_half_a_mile #subtext=Stunned

Half a mile? That’s way to close to us, but last night… how? #speaker=Cooper #left_portraits=heidi_half #right_portraits=cooper_half #voice=day_9_cooper_9.3_half_a_mile #subtext=Shocked

The wind… Last night’s storm might have muddled our signals. I thought Jean was farther, given his erratic pacing days ago. I didn’t think twice about the wind. I should’ve signaled multiple times to account for the wind’s interference, it was definitely stronger than normal. #speaker=Heidi #left_portraits=heidi_half #right_portraits=cooper_half #voice=day_9_heidi_9.16_the_wind_last_nights_storm #subtext=Thinking fast

Captain, we all missed it. Jean’s pacing and our situation distracted us. It had us all came to the logical conclusion that he was farther away. #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half #voice=day_9_samson_9.4_captain_we_all_missed_it #subtext=

What now, Captain? If they’re that close… #speaker=Cooper #left_portraits=heidi_half #right_portraits=cooper_half #voice=day_9_cooper_9.4_what_now_captain #subtext=

Change of plans! Another train’s half a mile ahead, likely stuck. We might be able to fix our train after all. We no longer need a large crew. Just a small light crew moving as fast as possible. It’s a sprint now. #speaker=Heidi #center_portraits=heidi_half #voice= #subtext=Swift, urgent

New team! I’m coming as well. Cooper, pick three men, lighten their loads. We move now to meet Jean before they start moving. Samson, you stay as well, you’re going to need all the energy you can muster once we return. The rest, stay put until I come back. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.17_change_of_plans_another_train #subtext=Swift, urgent

Ready, Captain. Let’s move. #speaker=Cooper #center_portraits=cooper_half #voice=day_9_cooper_9.5_ready_captain_lets_move #subtext=

Cooper chooses three volunteers quickly, shedding excess gear.

Heidi’s crew, poised for a deadly trek, races toward hope, steps light despite the snow.

~ ChangeScene("Blank")
~ FadeBackground("dirty_snow", 5, false)
~ LoopAudio("dragonwind")
~ LoopAudio("running_on_gravel")
~ ChangeScene("Dialog")

Alaskan Rail Track: The wind begins to pick up, creating a crisp, cold air under a rare warm front. Snow begins to dust the ground. Heidi, Cooper, and three volunteers trek half a mile toward Jean’s train, carrying only food rations, a rope, and a blanket for emergencies. Thickening clouds signal a looming blizzard, a calm before the storm.

Jean’s trumpet, clear at dawn, sparks hope. Half a mile separates the stranded crews, a distance that feels infinitely long. The crew moves briskly, balancing speed and stamina.

Heidi leads, coat dusted with snow, eyes scanning the path. Cooper and the volunteers follow, breaths clouding. The forest thins, revealing open snow. Shadowy figures—three—move toward them in the dawn light.

~ FadeAudioVolume("running_on_gravel", 0, 3)
~ FadeAudioVolume("dragonwind", 0.2, 3)
Captain, figures ahead! Jean, maybe? Or strangers, villagers, or someone dangerous? #speaker=Cooper #left_portraits=heidi_half,cooper_half #voice=day_9_cooper_9.6_captain_figures_ahead #subtext=Rushing to Heidi

If it’s Jean, he’ll answer. Hold steady. We’ll run if needed. #speaker=Heidi #left_portraits=heidi_half,cooper_half #voice=day_9_heidi_9.18_if_its_jean_hell_answer #subtext=Calm, raising her trumpet

~ PlayAudio("heidi_quick_trumpet")
She blows a sharp note, cutting through the air. The figures pause. A resonant trumpet responds, echoing clearly.

...

~ PlayAudio("jean_trumpet_ch9")
That’s Jean. Move fast, everyone, they’re just ahead! #speaker=Heidi #left_portraits=heidi_half,cooper_half #voice=day_9_heidi_9.19_thats_jean_move_fast #subtext=Relieved

~ ChangeScene("Blank")
~ FadeBackground("black", 2, false)
~ ChangeScene("Dialog")

The trio quickens pace, boots crunching. The figures approach, revealing Jean, his weathered face framed by a scarf, accompanied by a sharp-featured woman and a burly man.

Two crews, bound by trumpet calls, meet in Alaska’s frozen heart. Jean’s signal, lost in the wind, now bridges the gap.

The groups stop, panting, faces red from cold. Jean lowers his trumpet, eyes tired but warm. Lila, clutching a medical kit, nods warily. Amos, broad-shouldered, lugging on top a heavy sack.

~ ChangeScene("Blank")
~ FadeBackground("dirty_snow", 2, false)
~ ChangeScene("Dialog")

Jean, you’re a sight for sore eyes. Thought you were miles off with that wind. #speaker=Heidi #left_portraits=heidi_half,cooper_half #voice=day_9_heidi_9.20_jean_youre_a_sight_for_sore_eyes #subtext=Grinning, hand outstretched

Same, Heidi. Your signal was a ghost till this morning. Damn storm hid us. This is Lila, our nurse, and Amos, our best hand. #speaker=Jean #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half #voice=day_9_jean_9.1_same_heidi #subtext=Shaking her hand

Glad you’re here, ma’am. Jean’s been fretting. #speaker=Amos #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half #voice=day_9_amos_9.1_glad_you're_here_maam #subtext=Gruff but kind

Pleased to meet you, Captain Heidi. Heard a lot about you. Let’s make this quick though, we’re in a bit of mess. #speaker=Lila #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_lila_9.1_pleased_to_meet_you #subtext=Courteous

Our train’s down, cracked piston and cylinder, half a mile back. What’s got you stopped? Can you reverse to us? #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_heidi_9.21_our_train's_down_cracked_piston #subtext=Urgent

Frost heave from the blizzard a few days ago, or who knows when. Tracks are busted, rails cracked behind and ahead. We’re trapped. #speaker=Jean #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_jean_9.2_frost_heave #subtext=Sighing

How bad? Can you creep back slowly to our track? We need only one working train. #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_heidi_9.22_how_bad_can_you_creep #subtext=Direct, eyes narrowing

Wish we could, but the track’s a mess. When we hit that heave, the front wheels jumped, nearly derailed us. Felt like a herd of giant moose headbutted the engine all at once. Rails behind us split clean through, and the ties are shifted cockeyed. Ahead is no better, frost’s torn the track up; it looks like an entire large section is damaged and we’re stuck on that section. We tried inching back a foot or two, but the wheels ground something awful. One more push, and we’ll be off the rails for good, maybe even tear the whole undercarriage apart. #speaker=Jean #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_jean_9.3_wish_we_could #subtext=Shaking his head, voice heavy

Can we hammer the rails back, clear snow? We’ve got some extra tools. #speaker=Cooper #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_cooper_9.7_can_we_hammer_the_rails_back #subtext=

Tried it. Dug an hour to see the rails, cracks spread fifty feet back, more ahead. Frost lifted the ground, ties buried in ice. We’d need new rails and a proper crew to fix it. It looks like a storm is coming as well. Even if we try, the snow will pile up faster than we can dig; the wind will bury any progress we make. #speaker=Amos #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_amos_9.2_tried_it_dug_an_hour #subtext=

Your train’s stuck, ours won’t move without a new piston rod. Did you check our track beside yours? #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_heidi_9.23_your_trains_stuck_ours_wont #subtext=Processing

That’s why we came. Your signal told us you were stalled nearby, so we walked. Was hoping that your train is faring better than ours so we moved as fast as possible to get to you. I’m glad you had the same idea. #speaker=Jean #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_jean_9.4_that's_why_we_came #subtext=

As a quick catchup, what’s with the erratic pacing these last few days? #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_heidi_9.24_as_a_quick_catchup #subtext=

First day arriving at our village, we found our villagers plus another town’s. We merged everyone in because waiting wasn’t an option; it got overcrowded fast, the fever spread soon after. Rations and fuel ran low, so I took your stash, thinking you’d have enough. I’m sorry, Heidi… #speaker=Jean #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_jean_9.5_first_day_arriving #subtext=Voice heavy with guilt

You made the right call, those villagers needed you. We managed, barely, and that’s all that matter. If you want to redeem yourself, let us fix this problem together. Let’s salvage your piston and cylinder for our train. #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_heidi_9.25_you_made_the_right_call #subtext=Waving it off

Let’s do that, but half a mile’s haul in this cold is dangerous, and I’m not sure I have enough people on board that are healthy enough to help. The cylinder is about 3000 pounds and the piston almost 800. We’ll need at least 15-20 people just for the cylinder alone and another 4-6 people for the piston. #speaker=Jean #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_jean_9.6_let's_do_that_but_half_a_mile #subtext=Motivated

It’s okay, I got plenty of healthy men. Cooper, sprint back to our train. Rally every healthy hand, tell them we’re pulling Jean’s cylinder and piston to fix our engine, then driving to his train to grab his coal, rations, and villagers. Bring the crate drag from the wood haul, reinforce it with extra ropes and blankets for the weight. #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_heidi_9.26_its_okay_i_got_plenty #subtext=

On it, boss. Ready in twenty. #speaker=Cooper #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_cooper_9.8_on_it_boss_ready_in_twenty #subtext=Saluting

Heidi tilts her head to the darkening clouds. #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half

Blizzard’s coming. We’ll prep a second car for the sick once we transfer your villagers over. Two crate drag, blanket-wrapped, braided ropes, all hands pulling. Half a mile, twenty to thirty minutes if we push. #speaker=Heidi #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_heidi_9.27_blizzards_coming #subtext=Urgent

Sounds like a plan. #speaker=Jean #left_portraits=heidi_half,cooper_half #right_portraits=jean_half,amos_half,lila_half #voice=day_9_jean_9.7_sounds_like_a_plan #subtext=Nodding

Cooper sprints to Heidi’s train. Heidi and Jean’s crew headed toward Jean’s train, their steps quick in the brewing storm. The clouds darken, a low rumble in the distance. #left_portraits=heidi_half, #right_portraits=jean_half,amos_half,lila_half

Move fast, stay sharp. We’re bringing everyone home. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.28_move_fast_stay_sharp #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 2, false)
~ FadeBackground("jean_train_stuck", 3, false)
~ StopAudio("dragonwind")
~ LoopAudio("jean_train_background")
~ ChangeScene("Dialog")

Scene: Jean’s Train: The stalled train looms, tracks warped by ice heaves, cars packed with two villages’ worth of passengers. The air is crisp, clouds thickening. The crew arrive, ready to salvage the cylinder and piston. The passenger car is dim, warmed by a dwindling coal fire, villagers anxious.

Jean shouts toward the locomotive, voice urgent over the wind’s moan.

~ FadeAudioVolume("jean_train_background", 0.4, 3)
Harry! Dallas! Chloe! We’re back, meet us now! #speaker=Jean #left_portraits=jean_half,heidi_half #voice=day_9_jean_9.8_harry_dallas_chloe #subtext=

A lean male appears to rush out from nowhere along with another stocky young male. Not too far behind them was a wiry female. Tools could be heard second before, clanking about. #left_portraits=jean_half,heidi_half #right_portraits=harry_half

Captain? What’s the rush? Another crew? #speaker=Harry #left_portraits=jean_half,heidi_half #right_portraits=harry_half #voice=day_9_harry_9.1_captain_what's_the_rush #subtext=Confused

No questions. Grab wrenches, crowbars, everything to pull the cylinder and piston. Move! #speaker=Jean #left_portraits=jean_half,heidi_half #right_portraits=harry_half #voice=day_9_jean_9.9_no_questions #subtext=Firm

Harry and Dallas nod, preparing a mad dash to the locomotive. Jean turns to Heidi. #left_portraits=jean_half,heidi_half #right_portraits=harry_half,dallas_half

Listen up, everyone. Heidi’s captain for both trains now. Her word’s final, follow her like you follow me. #speaker=Jean #left_portraits=jean_half,heidi_half #right_portraits=harry_half,dallas_half #voice=day_9_jean_9.10_listen_up_everyone #subtext=Commanding

Jean and I will lead the piston and cylinder pull. Amos, Dallas, back us up, Harry, you continue stoking the firebox to keep everyone warm. Lila, Chloe, brief your passengers, keep them calm and call for a few extra men to help us. We need to move fast, that’s a lot of weight we need to move around. #speaker=Heidi #left_portraits=jean_half,heidi_half #right_portraits=harry_half,dallas_half #voice=day_9_heidi_9.29_jean_and_i_will_lead #subtext=Decisive

~ ChangeScene("Blank")
~ FadeAudioVolume("jean_train_background", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("soothing_train_moving")
~ SetAudioVolume("soothing_train_moving", 0)
~ FadeAudioVolume("soothing_train_moving", 1, 3)
~ FadeBackground("passenger_depot_jean", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Lila and Chloe climbs into the passenger car. Heidi and Jean lead to the locomotive, followed by Amos, Harry, and Dallas. Clouds darken, a low rumble signaling the storm. 

Lila faces fearful passengers, her voice steady. Chloe waves her hand grabbing attention.

~ FadeAudioVolume("soothing_train_moving", 0.4, 3)
Ahem, excuse me, a bit of your attention. Everyone, a moment of silence please! #speaker=Chloe #center_portraits=chloe_half,lila_half #voice=day_9_chloe_9.1_ahem_excuse_me #subtext=

Everyone, please calm down; I have good news. Though our tracks are busted, and many of us hit with fever, rescue is on the way. Captain Heidi train is half a mile off with a broken engine. Our plan now is to haul our piston and cylinder to her train. Once they attach it to their train, they’ll be able to come and take us all to the capital. You can trust her like you trust us. #speaker=Lila #center_portraits=chloe_half,lila_half #voice=day_9_lila_9.2_everyone_please_calm #subtext=Steady

What if they don’t make it? We’re low on everything. #speaker=Villager9female #center_portraits=chloe_half,lila_half #voice=day_9_villager9female_9.1_what_if_they #subtext=Anxious

They’ll make it. Captain Heidi’s crew is the best. Stay warm, save your strength. We’re in this together. Also I would like to ask for a few volunteer, anyone who is healthy please, we need you now more than ever. #speaker=Lila #center_portraits=chloe_half,lila_half #voice=day_9_lila_9.3_they'll_make_it #subtext=Reassuring

~ ChangeScene("Blank")
~ FadeAudioVolume("soothing_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("soothing_train_moving")
~ LoopAudio("jean_train_background")
~ FadeAudioVolume("jean_train_background", 0.4, 3)
~ FadeBackground("jean_train_stuck", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")
~ Delay(0.5)

Captain, we just need a few seconds for it to cool down. I’ve turned the valve to keep the steam from entering the cylinder. I’ll keep the train warm, you can fully concentrate on removing that piston and cylinder. I’ll help out where I can. #speaker=Harry #center_portraits=harry_half #voice=day_9_harry_9.2_captain_we_just_need #subtext=

~ FadeBackground("black", 4, false)
~ LoopAudio("train_repair")

They worked methodically under the gathering clouds, first shutting off the steam valves to drain the residual pressure from the cylinders, a crucial step to avoid scalding bursts in the biting cold. Harry monitored the gauges, ensuring the boiler cooled just enough while Dallas and Amos detached the piston rod from the crosshead with heavy wrenches, the metal groaning in protest as frozen bolts finally gave way after liberal applications of penetrating oil scavenged from the tool kit.

Once free, the crew pried the piston assembly out with crowbars, sliding the 800-pound component onto a padded blanket to prevent further damage, then turned to the heavier cylinder: unbolting it from the frame required jacks for support and coordinated lifts from six men, its 3,000-pound bulk finally wrested loose amid grunts and the clank of tools echoing across the snow.

About an hour has passed, wrenches turning, crowbars prying. Sweat beads despite the cold. They loosen the final bolt when a sudden shout echoes from the snow.

~ ChangeScene("Blank")
~ StopAudio("train_repair")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("jean_train_stuck", 5, false)
~ Delay(3)
~ ChangeScene("Dialog")
~ Delay(0.5)

Captain Heidi! We’re here! #speaker=Cooper #left_portraits=cooper_half #voice=day_9_cooper_9.9_captain_heidi_we're_here #subtext=Yelling, distant

Cooper sprints into view with volunteers dragging a reinforced crate sled with braided ropes, faces red, breaths clouding. #left_portraits=cooper_half

Right on time, Cooper. Cylinder’s ready, last bolt’s off. #speaker=Heidi #left_portraits=cooper_half #right_portraits=heidi_half #voice=day_9_heidi_9.30_right_on_time_cooper #subtext=Grinning

Jean twists the final bolt free. The crew carefully rolls the cylinder and piston, wrapping it in a blanket to prevent freezing, and secures it on the sled with several knots. Jean joins them.

Dallas, Amos, secure the piece using a trucker’s hitch. It’ll allow us to have a pulley-like mechanical advantage against all this weight. Cinch the ropes extremely tight to prevent slippage under tension or vibration during transport. #speaker=Heidi #left_portraits=harry_half,dallas_half #voice=

Everyone else, come here, let me show you how to do a trucker hitch. After this, you do it as well to speed everything up. First, secure one end of the rope to a fixed point on the sled, you can use a bowline knot like so, don’t worry too much about the name, just try to memorize how it’s done. Next drape the rope over the load, careful to avoid damage to the piston and cylinder but make sure it’s tight as well. Now create a loop in the working part of the rope, I’ll use an alpine butterfly for this. Again don’t worry about the name. Pass the free end through the loop and [grunting], pull to tighten. Finally secure with two half hitches around the taut line; this right here is the taught line. This should give us a 2:1 (two to one) or 3:1 (three to one) leverage. Those that remember go ahead and do it, those that don’t help out in any other way you can. Make sure to ask any of the crew member to double check your knot once you finish. #speaker=Heidi #center_portraits=heidi_half #voice=

Create multiple trucker hitches around it, aim for at least six points of attachment to secure it and distribute the weight so it doesn’t shift. #speaker=Heidi #center_portraits=heidi_half #voice=day_9_heidi_9.31_dallas_amos_secure_the_piece #subtext=Standing up, commanding

Captain, I got you some journal box grease for the sled! #speaker=Chloe #center_portraits=chloe_half #voice=day_9_chloe_9.2_captain_got_you_journal_box #subtext=

Thank you Chloe, this will make everything smoother, no pun intended. #speaker=Heidi #center_portraits=chloe_half #voice=day_9_heidi_9.32_thank_you_chloe_this_will #subtext=

Everyone worked tirelessly, arms and legs moving against the incoming storm. Eventually, the piston and cylinder were fully secure.

Jean, you stay back with Lila and Chloe, you got more all around experience. We don’t know what else could happen. Let Amos, Dallas, and Harry come with me. #speaker=Heidi #left_portraits=heidi_half #right_portraits=jean_half #voice=day_9_heidi_9.33_jean_you_stay_back #subtext=

I’m fine with that. You heard her, pull the sled, help reattach the parts. Lila, Chloe and I are enough here. #speaker=Jean #left_portraits=heidi_half #right_portraits=jean_half #voice=day_9_jean_9.11_i'm_fine_with_that #subtext=To Harry, Dallas, Amos

~ ChangeScene("Blank")
~ StopAudio("jean_train_background")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0.7)
~ FadeBackground("team_dragging_piston", 4, false)
~ ChangeScene("Dialog")

A sight to behold; there stood twenty or so men, a rope slung over their broad shoulders, ready to charge into their own battle.

We’re moving fast, half a mile, every second counts. Villagers pull the sled; train crew clear the path to save energy for repairs. Three groups: pullers, path-clearers, reserves. Rotate if tired. We’re not stopping until we’re at the train, and even after we reach it we will continue working until it’s installed. #speaker=Heidi #voice=day_9_heidi_9.34_we're_moving_fast_half_a_mile #subtext=Commanding

~ PlayAudio("snow_sled")
The crew departs, sled creaking under the cylinder’s weight. Heidi leads, Jean and Lila watching them vanish into the snow, the clouds now a heavy grey.

The sled cuts through the snow, a lifeline for two trains. Jean and Lila remain, guardians of a fevered crew, their hope pinned on Heidi’s success. The storm looms, and time is their enemy.

~ ChangeScene("Blank")
~ StopAudio("cold_strong_wind")
~ StopAudio("snow_sled")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot", 3, false)
~ LoopAudio("soothing_train_moving")
~ SetAudioVolume("soothing_train_moving", 0.4)
~ ChangeScene("Dialog")

Scene: Jean’s Passenger Car: Lila stands at the front, villagers huddled, children coughing, adults whispering.

I know it’s been rough, everyone but stay strong. I’ll be in charge while Jean’s at the firebox. Keep blankets tight, sip the spruce-needle tea to ease fevers. Keep those spirits high until Captain Heidi’s train comes. #speaker=Lila #center_portraits=lila_half #voice=day_9_lila_9.4_i_know_it's_been_rough #subtext=Steady

When’s that, Miss Lila? I’m scared. #speaker=Child7female #center_portraits=lila_half #voice=day_9_child7female_9.1 when's_that_miss_lila #subtext=Small voice

Soon, sweetheart. Heidi’s crew’s tough as nails. Be patient. #speaker=Lila #center_portraits=lila_half #voice=day_9_lila_9.5_soon_sweetheart #subtext=Kneeling, gentle

~ FadeBackground("black", 3, false)
Villagers sip tea, faces tired but hopeful.

~ ChangeScene("Blank")
~ StopAudio("soothing_train_moving")
~ ChangeScene("Blank")
~ FadeBackground("locomotive_interior_color", 3, false)
~ LoopAudio("normal_train_moving")
~ SetAudioVolume("normal_train_moving", 0)
~ FadeAudioVolume("normal_train_moving", 1, 3)
~ Delay(3)
~ ChangeScene("Dialog")

Lila heads to the locomotive, where Jean shovels coal, coat soaked with sweat. Chloe seem to have finish her shift given the coal dust on her.

~ FadeAudioVolume("normal_train_moving", 0.3, 3)
Chloe, never thought I’d see you shoveling coal. #speaker=Lila #left_portraits=lila_half #voice=day_9_lila_9.6_chloe_never_thought #subtext=Reporting

Chloe was too tired too respond, focus on resting as much as possible with no strength length for any remarks.

Captain, villagers are holding, but anxious. #speaker=Lila #left_portraits=lila_half #right_portraits=jean_half #voice=day_9_lila_9.7_captain_villagers_are #subtext=

Good, they’re not panicking. I estimate the sled will take an hour, maybe more. Attaching the cylinder’s another hour or two. If the storm hits mid-repair, they’re stuck till tomorrow, or longer. #speaker=Jean #left_portraits=lila_half #right_portraits=jean_half #voice=day_9_jean_9.12_good_they're_not #subtext=Wiping sweat, grim

Should we tell them? They’re fretting about the tracks, more delays could worsen their anxiety. #speaker=Lila #left_portraits=lila_half #right_portraits=jean_half #voice=day_9_lila_9.8_should_we_tell_them #subtext=Worried

We tell them. Hiding it risks worse panic; we’re at a point where there’s no point in hiding anything anymore. My earlier mistake following protocol with our little lie only made things worse. Here, let me do it this once. #speaker=Jean #left_portraits=lila_half #right_portraits=jean_half #voice=day_9_jean_9.13_we_tell_them #subtext=Firm

Jean leaves the firebox to Chloe, addressing the passengers. #left_portraits=lila_half

~ ChangeScene("Blank")
~ FadeAudioVolume("normal_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("normal_train_moving")
~ LoopAudio("soothing_train_moving")
~ SetAudioVolume("soothing_train_moving", 0.3)
~ FadeBackground("passenger_depot_jean", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Hi everyone, Heidi’s crew has our cylinder and piston, hauling it now. A potential blizzard is coming. If it hits during repairs, we will need to wait till tomorrow, or days, if it gets really bad. I won’t hide it from you; further delay is highly probable. But Heidi’s better than me, trust her like you trust me. We’re reaching the capital no matter what. #speaker=Jean #center_portraits=jean_half #voice=day_9_jean_9.14_hi_everyone_heidi #subtext=

Villagers nod, some gripping blankets, others praying. Jean returns to shovel coal, determined. #center_portraits=jean_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("soothing_train_moving")
~ FadeBackground("locomotive_interior_color", 3, false)
~ LoopAudio("normal_train_moving")
~ ChangeScene("Dialog")

Day 17: Jean’s Train: A blizzard roars, 20-30 mph winds piling snow against the cars. The passenger car is near-dark, the lights above their head flicking violently with the wind. Lila distributes the last tea, hands steady. Jean shovels continuous coal, breath ragged, Chloe awaiting her turn.

~ FadeAudioVolume("normal_train_moving", 0.4, 2)
Looks like the storm is hitting hard. They definitely won’t finish tonight. Tomorrow maybe, and even then I hope the cylinder works. Rushing a job like that won’t be pretty. #speaker=Jean #center_portraits=jean_half,chloe_half,lila_half #voice=day_9_jean_9.15_looks_like_the_storm #subtext=

Don’t worry to much captain, we got this. #speaker=Chloe #center_portraits=jean_half,chloe_half,lila_half #voice=day_9_chloe_9.3_don't_worry_to_much_captain #subtext=

Villagers are holding, but hopes thin. We’ve done all we can. #speaker=Lila #center_portraits=jean_half,chloe_half,lila_half #voice=day_9_lila_9.9_villagers_are_holding #subtext=Sighing, thinking to herself

~ FadeBackground("ch9_pg1_color_tophalf", 3, false)
Day 18 Morning: Scene: Jean’s Train: The blizzard eases to a 10 mph winds, -20°F, light snow falling. The passenger car is quiet, villagers half awake, anxiety preventing any true sleep. Jean sits by a frosted window, trumpet in hand, staring into the snow. Chloe joins him, face drawn.

No sign yet... Dawn’s here. If they don’t come soon— #speaker=Chloe #voice=day_9_chloe_9.4_no_sign_yet #subtext=Soft

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ FadeAudioVolume("normal_train_moving", 0, 3)
~ Delay(3)
~ ChangeScene("Dialog")

...

...

...

~ ChangeScene("Blank")
~ PlayAudio("amazing_grace")
~ Delay(51)
~ ChangeScene("Dialog")

A loud trumpet plays “Amazing Grace,” soaring over the snow. 

~ ChangeScene("Blank")
~ FadeBackground("black", 1, false)
~ Delay(51)
~ LoopAudio("steam_train_full_moving")
~ SetAudioVolume("steam_train_full_moving", 0.3)
~ ChangeScene("Dialog")

A steam engine’s rumble follows. Villagers stir, gasping, hope igniting.

~ FadeBackground("ch9_pg1_color_bottomhalf", 2, false)
That’s a trumpet! The train is here #image=ch9_pg1_color_bottomhalf #speaker=Villager9female #voice=day_9_villager9female_9.2_that's_a_trumpet #subtext=Shouting

It’s them! They’re coming! #speaker=Child7male #voice=day_9_childmale_9.1_it's_them_they're_coming #subtext=Excited

~ ChangeScene("Comic")
Jean, Chloe rush to the door, flinging it open, Lila already outside. Snow swirls, but the trumpet grows louder, the engine’s roar closer. Villagers lean out windows, faces alight. Jean, Chloe, and Lila stood outside staring into the horizon. #image=ch9_pg2_color #duration=13

Look… there! Lights in the snow! #speaker=Lila #voice=day_9_lila_9.10_look_there_lights #subtext=Grinning, tears in eyes

~ ChangeScene("Comic")
Heidi… you did it. #image=ch9_pg3_color #duration=7 #speaker=Jean #voice=day_9_jean_9.16_heidi_you_did_it #subtext=Nearly speechless

That’s the sound of heaven if I ever heard one. #speaker=Chloe #voice=day_9_chloe_9.5_that's_the_sound_of_heaven #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("cover_train_tender_color", 7, false)
~ FadeAudioVolume("steam_train_full_moving", 1, 7)
~ Delay(4)
~ ChangeScene("Dialog")

Through the falling snow, the headlamp glows, its whistle sharp and triumphant, Heidi’s trumpet leading the charge. A steel angel bearing down.

Hope, fragile as a flame, blazes to life. Heidi’s train, reborn, roars through the blizzard’s last gasp. The trumpet and engine swell, filling the air with promise. Jean and Lila stand in the snow, villagers cheering behind them, as Heidi’s train closes in, a beacon of salvation.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)

// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===
// === End of Chapter 9 ===

~ ChangeScene("Title")

Chapter 10 Day 18\\n<>
Sound From the Sky

~ ChangeScene("Blank")
~ FadeBackground("cover_train_tender_color", 5, false)
~ LoopAudio("steam_train_full_moving")
~ ChangeScene("Dialog")

Scene: Jean’s Train - Morning: Heidi’s train, its engine roaring with Jean’s salvaged cylinder and piston, soon rests beside Jean’s stalled train in the Alaskan wilderness, snow falling lightly. Jean’s passenger car buzzes with excitement, villagers pressing against frosted windows, breath fogging the glass. The air hums with hope, a safe town a day away.

Slowly but surely, the train came into view, slowing then stopping, presenting itself like new again

Heidi’s train ignites hope in Jean’s fever-worn villagers. The transfer of coal, rations, and people binds two crews into one. The rushed cylinder repair will be fully tested.

~ ChangeScene("Blank")
~ FadeAudioVolume("steam_train_full_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("steam_train_full_moving")
~ PlayAudio("steam_train_stopping")
~ FadeBackground("ch_8_train", 12, false)
~ Delay(10)
~ ChangeScene("Dialog")

Heidi steps off her train, coat dusted with snow, and is greeted by Lila and Jean outside.

~ LoopAudio("cold_strong_wind")
~ SetAudioVolume("cold_strong_wind", 0.3)
Heidi, you’re late, but damn, you’re a sight. I wasn’t sure I’d last, mentally or physically. #speaker=Jean #left_portraits=heidi_half #right_portraits=jean_half #voice=day_10_jean_10.1_heidi_you_re_late #subtext=Grinning, hoarse

Barely late, the storm slowed us by only a couple of seconds surely. So, can you still move? We’re still not home yet. #speaker=Heidi #left_portraits=heidi_half #right_portraits=jean_half #voice=day_10_heidi_10.1_barely_late_the_storm_slowed #subtext=Smiling

Got all the energy in the world if it means not dying out here. What’s the plan now? #speaker=Jean #left_portraits=heidi_half #right_portraits=jean_half #voice=day_10_jean_10.2_got_all_the_energy #subtext=Chuckling

Villagers lean out windows, cheering softly. Lila and Amos nod, ready for orders. Heidi surveys the trains, eyes sharp. #left_portraits=heidi_half #right_portraits=jean_half

Let’s move with urgency: coal, rations, people, two hours tops. Jean, lead the crew hauling food rations to our supply car. I’ll handle coal. Lila, Farin, Olivia, Chloe guide villagers to our second passenger car, make sure to separate Jean’s sick villagers. #speaker=Heidi #left_portraits=heidi_half #right_portraits=jean_half #voice=day_10_heidi_10.2_lets_move_with_urgency #subtext=Commanding

Rations it is. You heard her, let’s make room and move everyone and everything over. I’ll command the ration and passenger transfer; Captain Heidi’s on coal. Ladies, when any of you are open, come help us move supplies over next! #speaker=Jean #left_portraits=heidi_half #right_portraits=jean_half #voice=day_10_jean_10.3_rations_it_is #subtext=Saluting

Alright you two, this your time to shine. Remember, you’re in charge of all the other kids transferring over. Show them how we run this train, Captain. #speaker=Heidi #left_portraits=heidi_half #right_portraits=sara_half,tim_half #voice=day_10_heidi_10.3_alright_you_two_this_your_time #subtext=Turning to Tim and Sara

Tim and Sara stood tall and gave Heidi a salute, fully realizing their important role. They themselves, now put in the position of a Captain in their own merit. #left_portraits=heidi_half #right_portraits=sara_half,tim_half #voice=

Farin, Chloe, Olivia, and Lila guide villagers to Heidi’s second passenger car. Jean rallies Frank and Cooper, with villagers’ help, carrying rations from Jean’s supply car. Villagers, once shadowed by fever, stand straighter, eyes bright.

Heidi turns to Owen, Amos, Dallas, and Harry, pointing to the tender cars.

Let’s transfer the coal. As per our plan from earlier: dismantle three crates for a flat panel, three wide. Tie with rope, drape a wet blanket over it and it should freeze in minutes, forming a slick pathway. One side fills the burlap sacks with coal, ties a long rope to each, then throw the rope across to the other tender, and the other side pulls. Empty sacks go back for refills. #speaker=Heidi #center_portraits=heidi_half #voice=day_10_heidi_10.4_lets_transfer_the_coal #subtext=Summarizing

~ PlayAudio("arranging_supply_edit")
The crew gathers panels from pried-open crates, forming a six-foot-long, one-foot-wide bridge. Owen and Amos lash it with braided ropes, looping them through handrails on both tenders. Dallas and Harry soak a blanket in water, draping it over the panels. It freezes quickly, creating the slick surface.

Filling sacks now! Half a bushel coming soon! #speaker=Dallas #center_portraits=dallas_half #voice=day_10_dallas_10.1_filling_sacks_now #subtext=Calling

Dallas and Harry fill sacks with coal from Jean’s tender, tying them with two half-hitch knots. Amos and Owen, on Heidi’s side, grab the flung rope.

1, 2, Pull! #speaker=Owen #center_portraits=owen_half #voice=day_10_owen_10.1_1_2_pull #subtext=Shouting

The first sack slides across the icy bridge, emptied into Heidi’s tender. The rope returns, and the process repeats, coal piling high. Their teamwork seamless, rapid hand movements blurring in the cold.

The bridge works like a marvel, sacks gliding like sleds. Jean, overseeing rations, pauses to watch, admiration on his face. The command car brims with excess cans, the supply car packed with coal and food.

. #right_portraits=lila_half,farin_half,olivia_half,chloe_half
. #left_portraits=lila_half,farin_half,olivia_half,chloe_half

Lila and Farin settle Jean’s villagers, sick in the second car, healthy in the first, some on floors. Olivia tends the sick, their faces brighter despite coughs. Chloe shifts to helping Jean with supplies. Samson and Cooper swap wood for coal in one tender to protect the new cylinder.

~ FadeBackground("black", 3, false)
The transfer finishes in two hours. Heidi climbs to the locomotive, checking the cylinder with Samson. The engine hums steadily.

~ ChangeScene("Blank")
~ StopAudio("cold_strong_wind")
~ FadeBackground("locomotive_interior_color", 3, false)
~ LoopAudio("normal_train_moving")
~ SetAudioVolume("normal_train_moving", 0.4)
~ ChangeScene("Dialog")

Is the engine holding up? #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half

It’s holding, but I’ll watch closely, hopefully no more surprises. #speaker=Samson #left_portraits=heidi_half #right_portraits=samson_half #voice=day_10_samson_10.1_it's_holding_but

I'm all for surprise, but I believe sharing is caring. Let us move, the next populated town is about a day away. #speaker=Heidi #left_portraits=heidi_half #right_portraits=samson_half #voice=day_10_heidi_10.5_good_plan_let_us_move #subtext=Reassuring

~ ChangeScene("Blank")
~ FadeAudioVolume("normal_train_moving", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("normal_train_moving")
~ FadeBackground("to_the_capital_color", 3, false)
~ LoopAudio("soothing_train_moving")
~ ChangeScene("Dialog")

The train lurches forward, villagers cheering from both cars. The weather seems to be improving, clouds thinning and the sunlight piercing through. Mara restarts storytime, welcoming all; children play loudly on the trumpet. Murmurs turn joyful, hope infectious.

Day 19: Passenger Car - Evening: The train chugs steadily through the Alaskan wilderness, the horizon ablaze with a warm sunset, golden light spilling through frosted windows. The cars creak softly, their rhythm a gentle lullaby. Most villagers asleep, bundled in blankets, their faces softened by exhaustion. A few remain awake, their eyes reflecting the fading glow.

The day slips by in a quiet haze, a stark contrast to the chaos of the past weeks. The safe town lies just hours away, a beacon of rest after storms, shortages, and broken cylinders. Fatigue blankets the train, but hope hums beneath it, carried in the sunset’s warmth.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("passenger_depot_sunset", 3, false)
~ Delay(4)
~ ChangeScene("Dialog")

Heidi sits near the window in the first passenger car, her trumpet resting on her lap, polished but silent. Jean slumps beside her, his own trumpet tucked into his coat, his breathing heavy with fatigue. Lila, across the aisle, tucks a blanket around a sleeping child, her movements slow but tender. Olivia, in the second car, hums softly to a recovering villager, her voice a faint echo through the car’s partition.

~ FadeAudioVolume("soothing_train_moving", 0.4, 3)
Didn’t think we’d see anything this beautiful after all we’ve been through. #speaker=Heidi #center_portraits=heidi_half,jean_half #voice=day_10_heidi_10.6_didnt_think_wed_see_anything #subtext=Voice low, almost a whisper

Feels like the world’s finally catching its breath right along with us. Thought we’d be staring at snow and rust forever. Makes you think we might actually make it, doesn’t it? #speaker=Jean #center_portraits=heidi_half,jean_half #voice=day_10_jean_10.4_feel_like_the_world #subtext=Eyes weary, a faint smile

We will, 557 carried us this far, and I’m sure it will continue to carry us well into the future. And these people… #speaker=Heidi #center_portraits=heidi_half,jean_half #voice=day_10_heidi_10.7_we_will_this_old_trains #subtext=Nodding, fingers brushing her trumpet

She glances at the sleeping villagers. #center_portraits=heidi_half,jean_half

They’re stronger than what you or I gave them credit for. #speaker=Heidi #center_portraits=heidi_half,jean_half #voice=day_10_heidi_10.8_theyre_stronger_than_what #subtext=

Lila looks up, catching Heidi’s eye. She crosses the aisle, settling nearby, her hands folded in her lap. 

They’re dreaming of the town already. One of the kids asked if they’ll have hot soup there. Broke my heart a little. #speaker=Lila #center_portraits=lila_half #voice=day_10_lila_10.1_they're_dreaming #subtext=Softly

They’ll have soup, Lila. And blankets, and a chance to stop running. #speaker=Heidi #center_portraits=lila_half #voice=day_10_heidi_10.9_theyll_have_soup_lila #subtext=Smiling faintly

Is everyone doing okay? Let me know if you feel anything weird. Look at the sunset outside, everyone. Isn’t it nice? Been a while since we had nice… #speaker=Olivia #center_portraits=olivia_half #voice=day_10_olivia_10.1_is_everyone_doing_okay #subtext=From the second car, voice carrying faintly

~ ChangeScene("Blank")
~ FadeBackground("passenger_depot_purple", 4, false)
~ ChangeScene("Dialog")

The sunset deepens to a soft purple. Mara, sitting near the back, closes her storybook, her eyes heavy but content. A child beside her clutches a small wooden toy, asleep. The train’s lights flicker on, casting a warm glow over the car, shadows dancing gently.

Feels like we’re stealing this moment. After everything; Bobby’s outburst; the ice heave; your busted train… we earned it. #speaker=Heidi #center_portraits=heidi_half,jean_half #voice=day_10_heidi_10.10_feels_like_were_stealing_this #subtext=Leaning back, voice soft

Yeah... earned it alright... next time, let’s use… jetpacks… and polar bears… polar bears with jetpacks… #speaker=Jean #center_portraits=heidi_half,jean_half #voice=day_10_jean_10.5_yeah_earned_it_alright #subtext=Whispering, almost to himself, dozing slowly into deep sleep

Jean’s head lolls, fully asleep now. Heidi smiles faintly, then glances across the car. Bobby sits alone in a shadowed corner seat, arms loosely crossed, staring out at the sunset. His face, etched with days of grit, softens in the golden light. She stands quietly, trumpet in hand, and walks over, her boots soft on the creaking floor. #center_portraits=heidi_half,jean_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ PlayAudio("heidi_walking_1")
~ FadeBackground("passenger_depot_purple", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Bobby. How’s everything holding up? You’ve been quiet since the transfer. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_10_heidi_10.11_bobby_hows_everything_holding #subtext=Settling into the seat across from him, voice gentle but direct

A lot has happened, Captain. Too damn much. Started with you rolling in late, me snapping at ya like a fool. Thought you capital kids were just playing hero. Then the cold snap, the lies about the stash... damn near broke us all when the truth hit. Then the wood hauls freezing my hands raw, engine crackin’ like old ice, that trek we geared up for... attaching the train part, praying the storm wouldn’t bury us. And now? Two trains’ worth of folks, breathing easy for the first time. #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_10_bobby_10.1_a_lot_has_happened,_captain #subtext=Eyes still on the horizon, voice gruff but steady, a long pause before he speaks

He turns to her, eyes meeting hers, hardened by war, softened by survival. A rare, faint smile cracks his face. #left_portraits=heidi_half #right_portraits=bobby_half

Glad we decided to work together when it counted. You listening to a stubborn logger like me... that changed things. Hope we keep it that way. Capital or not, we ain’t done yet. I believe there’s still something you and I still need to do once we reach the capital. #speaker=Bobby #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_10_bobby_10.2_glad_we_decided_to_work #subtext=Nodding slowly

Wouldn’t have it any other way, Mr. Bobby. Stubborn loggers make the best partners. #speaker=Heidi #left_portraits=heidi_half #right_portraits=bobby_half #voice=day_10_heidi_10.12_wouldnt_have_it_any_other_way #subtext=Dry smile, but genuine warmth in her eyes

Bobby huffs a quiet laugh, turning back to the sunset. Heidi lingers a moment, then rises silently, returning to her seat. The train chugs on, its rhythm steady, the sunset fading to twilight. The sleeping villagers breathe evenly, their faces lit by the last rays. Lila rests her head against the window, eyes closing. Heidi wraps her arms around her trumpet, the silence warm and heavy with unspoken hope. #left_portraits=heidi_half

The train’s clatter softens, a distant owl hoots, and the wind hums faintly outside. The car feels like a cocoon, holding its passengers in a fleeting calm before the safe town’s promise. #left_portraits=heidi_half

~ ChangeScene("Blank")
~ FadeAudioVolume("soothing_train_moving", 1, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("train_through_city_color", 4, false)
~ Delay(5)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("fairbanks_alaska", 3, false)
~ Delay(3)
~ PlayAudio("steam_train_stopping")
~ Delay(7)
~ ChangeScene("Dialog")

Day 20: Safe Town - Morning: The train settles at a lantern-lit station, snow falling lightly. The town glows with post-war resilience: a clinic, supply depot, restaurant, and clothing store bustling. Villagers crowd the cars, faces bright. The command car brims with rations, the supply car packed with coal and food from Jean’s train.

The town shines as a beacon after days of cold and fear. Heidi’s patched train has carried two crews to refuge, the capital a day away.

~ FadeAudioVolume("soothing_train_moving", 0, 3)

Heidi steps off, followed by Jean and Samson, eyes on the locomotive. Lila and Olivia organize passengers.

~ StopAudio("soothing_train_moving")
Farin, head to the clinic. Inform them we have mildly sick passengers. Have them prepare for a crowd. This town’s trained for emergency stops; the clinic should be that way. #speaker=Heidi #left_portraits=heidi_half #right_portraits=farin_half #voice=day_10_heidi_10.13_farin_head_to_the_clinic #subtext=

On it, Captain. #speaker=Farin #left_portraits=heidi_half #right_portraits=farin_half #voice=day_10_farin_10.1_on_it_captain #subtext=

She sprints off. #left_portraits=heidi_half

Dallas, tell a nearby restaurant a large crowd’s coming, they can bill the Alaska Railroad. Harry, grab fresh clothing at the thrift store. Everyone needs new sets to aid recovery. #speaker=Heidi #left_portraits=heidi_half #right_portraits=dallas_half,harry_half #voice=day_10_heidi_10.14_dallas_tell_a_nearby_restaurant #subtext=

Dallas and Harry nod, rushing to a diner and thrift store. #left_portraits=heidi_half

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("inside_hospital", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Scene: Clinic: Farin enters, breathless.

Hi, I’m with the Alaska Railroad. We made an emergency stop with a packed train, several sick. Can you see them immediately? #speaker=Farin #center_portraits=farin_half #voice=day_10_farin_10.2_hi_i_m_with_the_alaska_railroad #subtext=

One moment please. #speaker=Receptionist #center_portraits=farin_half #voice=day_10_receptionistclinic_10.1_one_moment_please #subtext=

The receptionist quickly enters the area behind. A few minutes pass, and you could see what seems like two nurses rushing out of the hospital. #center_portraits=farin_half

Hello, the nurses are running to a nearby pharmacy and store to grab extra fever medicine, bandages, and whatever else we will need to accommodate your request. A doctor will be out shortly to discuss more details. Thank you. #speaker=Receptionist #center_portraits=farin_half #voice=day_10_receptionistclinic_10.2_hello_the_nurses #subtext=

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("cookie_jar_restaurant", 3, false)
~ Delay(3)
~ LoopAudio("cookie_jar_ambience")
~ SetAudioVolume("cookie_jar_ambience", 0.4)
~ ChangeScene("Dialog")

Scene: Diner: Dallas enters, facing a startled receptionist.

Just one, sir? #speaker=Receptionist #center_portraits=dallas_half #voice=day_10_receptionistdiner_10.1_just_one_sir #subtext=

Actually… #speaker=Dallas #center_portraits=dallas_half #voice=day_10_dallas_10.2_actually #subtext=

He explains the crowd, the receptionist’s eyes widening. #center_portraits=dallas_half

One moment… I need my manager. #speaker=Receptionist #center_portraits=dallas_half #voice=day_10_receptionistdiner_10.2_one_moment #subtext=

~ ChangeScene("Blank")
~ FadeAudioVolume("cookie_jar_ambience", 0, 3)
~ FadeBackground("black", 3, false)
~ Delay(3)
~ StopAudio("cookie_jar_ambience")
~ LoopAudio("steamtrainstation")
~ SetAudioVolume("steamtrainstation", 0.4)
~ FadeBackground("fairbanks_alaska", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Scene: Train Station: Heidi, Jean, and Samson stand by the locomotive, eyeing the cylinder. A faint steam hiss escapes, barely audible.

Think it’ll hold to the capital? #speaker=Jean #center_portraits=heidi_half,jean_half,samson_half #voice=day_10_jean_10.6_think_it'll_hold #subtext=Quiet

Oh, I hear a crack already. #speaker=Heidi #center_portraits=heidi_half,jean_half,samson_half #voice=day_10_heidi_10.15_oh_i_hear_a_crack_already #subtext=Sarcastic

She kicks the cylinder playfully, testing it. #center_portraits=heidi_half,jean_half,samson_half

Don’t trust it. Rushed job, dragged half a mile in cold. That hiss might be a hairline crack. One jolt and we’re stranded again. #speaker=Samson #center_portraits=heidi_half,jean_half,samson_half #voice=day_10_samson_10.2_don't_trust_it #subtext=Grim

Heidi, Samson, and Jean begin kicking the cylinder, sarcastically making sure everyone around hears them, hoping for a dent to justify a clear reason for stopping to shorten the already long report they have to write. #center_portraits=heidi_half,jean_half,samson_half

It’s small, still enough to safely take us to capital. #speaker=Heidi #center_portraits=heidi_half,jean_half,samson_half #voice=day_10_heidi_10.16_its_small_still_enough #subtext=Kicking again

If it were bigger, no chance we’d risk lives. #speaker=Jean #center_portraits=heidi_half,jean_half,samson_half #voice=day_10_jean_10.7_if_it_were_bigger #subtext=Kicking again

If it’s too damaged, they can’t blame us for staying. #speaker=Samson #center_portraits=heidi_half,jean_half,samson_half #voice=day_10_samson_10.3_if_it's_too_damaged #subtext=Kicking again

The tiny dent holds; they grin at their excuse. #center_portraits=heidi_half,jean_half,samson_half

Farin sprints toward them, panting, face flushed.

What’s the rush? Also, we’re changing plans, no capital run. The engine’s too risky with that rushed repair, it shows signs of a possible dent. Right there as you can clearly see. #speaker=Heidi #left_portraits=heidi_half #right_portraits=farin_half #voice=day_10_heidi_10.17_whats_the_rush_also_were #subtext=Curious

She points directly at the suspicious area. #speaker=Heidi #left_portraits=heidi_half #right_portraits=farin_half

We’re calling for a rescue train. #speaker=Heidi #left_portraits=heidi_half #right_portraits=farin_half

But, Captain… she’s already on her way! #speaker=Farin #left_portraits=heidi_half #right_portraits=farin_half #voice=day_10_farin_10.3_but_captain_she's_already #subtext=Gasping, urgent

She? Who’s coming? #speaker=Heidi #left_portraits=heidi_half #right_portraits=farin_half #voice=day_10_heidi_10.18_she_whos_coming #subtext=Confused

There’s no scheduled departures for weeks. No one leaves without clearance, I doubt they can gather a crew fast enough. #speaker=Jean #left_portraits=heidi_half,jean_half #right_portraits=farin_half #voice=day_10_jean_10.8_there's_no_scheduled #subtext=

One person could. #speaker=Farin #left_portraits=heidi_half #right_portraits=farin_half #voice=day_10_farin_10.4_one_person_could #subtext=Catching breath

You mean… #speaker=Heidi #left_portraits=heidi_half #right_portraits=farin_half #voice=day_10_heidi_10.19_you_mean #subtext=

~ ChangeScene("Blank")
~ StopAudio("steamtrainstation")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ LoopAudio("trainstationambiance")
~ SetAudioVolume("trainstationambiance", 0)
~ FadeAudioVolume("trainstationambiance", 1, 3)
~ FadeBackground("fairbanks_main_station", 4, false)
~ Delay(4)
~ ChangeScene("Dialog")

Scene: Capital Station - Minutes Earlier: The bustling station shines bright, a hub of post-war rebuilding. Olga, 52, stands tall, trumpet at her hip, her crew of three young engineers checking a roaring train. Marshall, the station manager, sprints over, furious.

~ FadeAudioVolume("trainstationambiance", 0.4, 3)
Olga, you goddamn woman! You’re retired! This isn’t authorized! #speaker=Marshall #right_portraits=marshall_half #voice=day_10_marshall_10.1_olga_you_goddamn_woman #subtext=Yelling, breathless

Marshall, you worry too much! My two favorite students are out there, I can’t sit idle. Besides, the doctor says to move around every once in a while! #speaker=Olga #left_portraits=olga_half #voice=day_10_olga_10.1_marshall_you_worry_to_much #subtext=Smirking, yelling back

Her crew flinches, eyes shining with pride. Marshall waves a telegraph slip. #left_portraits=olga_half

Dammit, those office idiots looked at her for a split second and backed off just because she has a bit of seniority over them. They had one simple job! Hey, pick up! #speaker=Marshall #center_portraits=marshall_half #voice=day_10_marshall_10.2_dammit_those_office_idiots #subtext=Still sprinting, angry

Sir we- #speaker=Traindispatcher #center_portraits=marshall_half #voice=day_10_traindispatcher_10.1_sir_we #subtext=

What the hell are you doing! Why did you let her do what she want! Do you let anyone slightly older than you do whatever they please! #speaker=Marshall #center_portraits=marshall_half #voice=day_10_marshall_10.3_what_the_hell_are_you_doing #subtext=Screaming

But sir… if it was anyone else we would have stopped them, regardless of their title. But… that’s Captain Olga… #speaker=Traindispatcher #center_portraits=marshall_half #voice=day_10_traindispatcher_10.2_but_sir_if_it_was #subtext=Reeling, apologetic

Olga, you can’t just!- #speaker=Marshall #center_portraits=marshall_half #voice=day_10_marshall_10.4_olga_you_can't_just #subtext=Focusing back on Olga, still sprinting, panting, yelling

Catch me next time, Marshall! I’m bringing them home! #speaker=Olga #center_portraits=olga_half #voice=day_10_olga_10.3_catch_me_next_time #subtext=Leaning out, blowing a kiss

Olga’s train pulls out, headlamp cutting through dusk. Marshall stands, fists clenched, scream echoing through the station, years lost on him from the sprint, just like the old days when she and him were part of the same crew.

~ ChangeScene("Blank")
~ FadeBackground("black", 3, false)
~ Delay(3)
~ FadeBackground("olga_inside_train", 3, false)
~ Delay(3)
~ ChangeScene("Dialog")

Been a while since I’ve been on you… feels great. Nothing too rough this time. Let’s go girl, for a little run around the park… just like old times. #speaker=Olga #voice=day_10_olga_10.4_been_a_while #subtext=Cheerful, soft spoken

~ FadeBackground("black", 3, false)
~ PlayAudio("steam_train_with_whistle")
The town hums, villagers stepping into new coats, the clinic buzzing, the diner chaotic with orders. Olga’s train races toward them, her trumpet sounding once more.

// === THE END ===
// Return to main game screen
// Sound From the Sky — Complete