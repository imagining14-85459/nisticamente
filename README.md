Humanisticamente Brainstorm so far

Basically most games have the demons and gods have special powers, but this 
game is more focused on the aspects of being human. We're not going all
cheesy into being like, empathy, but sort of like in a fantastical way.
I'm thinking of making a 2D world like Prodigy, and its like an RPG. 

You do quests and run into these people you have to battle with. Sometimes
they're secretly gods or demons, yk? 

More urban fantasy, tilemap game. Quests can be looking for supernatural 
distortions, and there's scanners that can check if there's a heartbeat in a 
person, etc. 

To start coding I need to know what scenes are needed to make. 
To start I'll start making a character. then i need wasd, camera, and a layer i think

current error: player_near variable is still not moving close enuff and so the collision body isnt triggering, still new to game dev so i gotta fix that

Whats next: 
	- randomize heartbeat so that its not random, bc it depends where u are in the world
	and what you are doing, what they are doing, WHAT that character looks like, so we need spawn
	variables too, where they spawn, why they spawn, important ones that are there for a reason or a misson.
	- Make scanner usage not always happening and not always correct,
	so that you have to use currency or level up or complete quests to upgrade ur tech
	- design different characters (character design art), with different lore, backstories,
	strengths
- Twists: you cast spells to take down mosnters, while gods and demons weaponize 
humanity against you. They have guns and bombs and attack drones too. So we need extra buttons for tech loadouts.
I need to figure out a way to make wins and losses skills and strategy based
rather than random coin flips. We need elemental/spell counters tied to the chosen
characters skit/lore. 

RIGHT NOW, battle scene is purelu baseline while I figure these things out. BattleScene.tscn
made with deterministic math (no random damage rolls), spell affinities (Binding vs Astral), and the Humanity Plague meter
using placeholder names that i can easily rename once I design the characters.

UPDATES (12.17.2026 at 11:32am): I added dialogue logic for the NPC's and attempted adding
a zone portal so that you can walk between scenes. You just drag ZonePortal to different spots
in your scene and set its path in the Inspector. I'll draw the art first.

So I need a storyline first before I can write all these things. RN I am greyboxing, 
making it so that each thing is kind of the baseline layout. Like, add switching between different
backgrounds for a scene, coding a tilemap, sort of setting up the world map so you can go to different
places, unlock different places, yk? Baseline stuff rn. 

Right now, scanning a peaceful human hits a dead end 
because NPCs only have scanner logic. 
By upgrading existing ScannerHUD
 into a combined Dialogue + Scanner Box, every NPC can talk, drop clues, and be scanned
and you can place as many unique NPCs across different city districts as you want.
