function loadStoryMatch()
{
   teamSelect[2] = 2;
   teamSelect[3] = 0;
   teamSelect[4] = 0;
   if(charSelect[1] == 1)
   {
      if(levelID == 0)
      {
         arenaSelect = 3;
         charSelect[2] = 3;
         battleTitle = "1 of 4 : Red Is the New Color of Envy";
         battleComments = "P-Bot wants to get his hands on Alloy\'s suit, but a doubly powerful P-Bot could become a real tyrant to Newgrounds. Power him down.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 5;
         charSelect[2] = 5;
         battleTitle = "2 of 4 : So That\'s Where He Got His Name";
         battleComments = "A lone samurai is rampaging through Newgrounds with little explanation as to why. Stop him before he does any more damage.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 9;
         charSelect[2] = 8;
         teamSelect[2] = 1;
         charSelect[3] = 7;
         teamSelect[3] = 2;
         charSelect[4] = 6;
         teamSelect[4] = 2;
         battleTitle = "3 of 4 : Alloy Pitches In";
         battleComments = "Piconjo and Salad Fingers have poor Tankman backed into a corner. It\'s Alloy\'s civic duty to help turn the tide in his fight.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 2;
         charSelect[2] = 9;
         battleTitle = "FINAL : Space Invaders";
         battleComments = "A genuine alien. It\'s a stretch, but maybe he\'d have some answers about where Alloy\'s suit came from, even if he has to beat them out.";
      }
   }
   else if(charSelect[1] == 2)
   {
      if(levelID == 0)
      {
         arenaSelect = 1;
         charSelect[2] = 9;
         battleTitle = "1 of 4 : Worlds Collide";
         battleComments = "Who\'s never wondered who would win in a fight between Pico and Alien Hominid? Guess we\'ll see.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 3;
         teamSelect[2] = 1;
         charSelect[2] = 8;
         teamSelect[3] = 2;
         charSelect[3] = 1;
         teamSelect[4] = 2;
         charSelect[4] = 3;
         battleTitle = "2 of 4 : Skins Against Scraps";
         battleComments = "Seems the two robots have reverted to their \'destroy all humans\' assembly. Team up with Tankman to take them down.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 6;
         charSelect[2] = 4;
         teamSelect[2] = 1;
         charSelect[3] = 10;
         teamSelect[3] = 2;
         battleTitle = "3 of 4 : Pico V.S. Convict";
         battleComments = "A recreation of the original battle, Pico and Nene face Convict in the school.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 4;
         charSelect[2] = 7;
         battleTitle = "FINAL : Good and Evil";
         battleComments = "Born from everything evil about Pico and Newgrounds alike, Piconjo seeks to overthrow Pico and claim his throne.";
      }
   }
   else if(charSelect[1] == 3)
   {
      if(levelID == 0)
      {
         arenaSelect = 1;
         charSelect[2] = 7;
         battleTitle = "1 of 4 : Blam Or Protect";
         battleComments = "Piconjo is trying to sneak some more spam submissions through the portal. Blam this piece of crap!";
      }
      else if(levelID == 1)
      {
         arenaSelect = 3;
         teamSelect[2] = 1;
         charSelect[2] = 2;
         teamSelect[3] = 2;
         charSelect[3] = 3;
         battleTitle = "2 of 4 : PBot 2.0";
         battleComments = "From corners unknown, a newer, shinier, and deadlier robot has emerged in P-Bot\'s image. Pico will help to keep retro in style.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 5;
         charSelect[2] = 5;
         battleTitle = "3 of 4 : The Long Arm of the Law";
         battleComments = "P-Bot has grown tired of Samurai Asshole\'s vigilante justice so he\'ll be solving the problem with a little police brutality.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 9;
         charSelect[2] = 8;
         battleTitle = "FINAL : Civil Disobedience";
         battleComments = "For too long, Tankman has wrecklessly torn through the streets of Newgrounds on his high and mighty tank. Step in and restore civility.";
      }
   }
   else if(charSelect[1] == 4)
   {
      if(levelID == 0)
      {
         arenaSelect = 10;
         charSelect[2] = 6;
         battleTitle = "1 of 4 : Touchy Feely";
         battleComments = "Some creepy pervert has stumbled into Newgrounds with a strange \'touching\' habit. Despite popular belief, Nene will not let just anyone get their hands on her.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 5;
         charSelect[2] = 5;
         battleTitle = "2 of 4 : The Biggest Stick Wins";
         battleComments = "Samurai Asshole seems to fancy himself an untouchable warrior behind that flimsy sword. Nene will cut down his ego a few bars with her two razor-edged friends.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 6;
         charSelect[2] = 2;
         teamSelect[2] = 1;
         charSelect[3] = 10;
         teamSelect[3] = 2;
         battleTitle = "3 of 4 : I think Nene Was There Too";
         battleComments = "It\'s time to view the notorious defeat of Convict from another perspective. Was Pico the real hero?";
      }
      else if(levelID == 3)
      {
         arenaSelect = 2;
         charSelect[2] = 2;
         battleTitle = "FINAL : A Female President in 2008";
         battleComments = "When word hit the public that Nene was the true captor of Convict, Pico felt he had no choice but to show that Nene\'s power could not match his.";
      }
   }
   else if(charSelect[1] == 5)
   {
      if(levelID == 0)
      {
         arenaSelect = 4;
         charSelect[2] = 7;
         battleTitle = "1 of 4 : To Do:";
         battleComments = "Samurai has a long list of people who might have destroyed his village. The obvious first is the insidious villain, Piconjo.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 3;
         charSelect[2] = 1;
         battleTitle = "2 of 4 : Rumble in the Scrapyard";
         battleComments = "Who else could have had the power to ruin an entire society? Apparently there\'s a boy who\'s attained great strength from an alien-robotic suit.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 5;
         charSelect[2] = 2;
         battleTitle = "3 of 4 : Returning to the Scene";
         battleComments = "Much to his surprise, Pico has shown up in the samurai\'s land and is wreaking havoc. But Pico is a hero, why would he have razed Asshole\'s village?";
      }
      else if(levelID == 3)
      {
         arenaSelect = 10;
         charSelect[2] = 2;
         teamSelect[2] = 1;
         charSelect[3] = 10;
         teamSelect[3] = 2;
         battleTitle = "FINAL : The Man Behind the Curtain";
         battleComments = "The plot thickens as the real Pico finds Asshole and explains to him that he\'s been framed by the shapeshifter, Convict. Team up to punish his deception.";
      }
   }
   else if(charSelect[1] == 6)
   {
      if(levelID == 0)
      {
         arenaSelect = 3;
         charSelect[2] = 1;
         battleTitle = "1 of 4 : Mother Never Taught Him to Share";
         battleComments = "Mr. Fingers has found a boy with a peculiar toy - some sort of robut suit. But he\'s not being very kind about giving Salad a turn with it.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 5;
         charSelect[2] = 5;
         battleTitle = "2 of 4 : Hostile Reception";
         battleComments = "Salad Fingers was only looking for some nettles to please his fingers when he stumbled across the nasty curator of a japanese garden.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 2;
         charSelect[2] = 9;
         battleTitle = "3 of 4 : Friend From Out of Town";
         battleComments = "When a flying auto crashed in a local town, Salad Fingers thought he might be able to make a new friend, but this strange critter seems threatened by him.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 1;
         charSelect[2] = 3;
         battleTitle = "FINAL : Hello, Curious Stranger";
         battleComments = "So many points and bumps and hidden surprises. This P-Bot would make a pleasurable addition to Salad Fingers\' home. He won\'t go easily though.";
      }
   }
   else if(charSelect[1] == 7)
   {
      if(levelID == 0)
      {
         arenaSelect = 1;
         charSelect[2] = 3;
         battleTitle = "1 of 4 : The Bird in the Bush";
         battleComments = "Before Piconjo can begin toppling Newgrounds\' figureheads, he must first eliminate NG\'s guardian, P-Bot, who would eventually interfere anyway.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 9;
         charSelect[2] = 4;
         teamSelect[2] = 2;
         charSelect[3] = 8;
         teamSelect[3] = 2;
         battleTitle = "2 of 4 : Where the Enemy Sleeps";
         battleComments = "Piconjo has become aware of a sordid affair between Tankman and Nene. Seems like the perfect chance to remove two nuissances at once.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 7;
         charSelect[2] = 1;
         battleTitle = "3 of 4 : There, Behind the Frito-Lays";
         battleComments = "Apparently some new hero has a suit with incredible powers. Might be best to catch him off-guard, at the store.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 8;
         charSelect[2] = 9;
         teamSelect[2] = 2;
         charSelect[3] = 2;
         teamSelect[3] = 2;
         battleTitle = "FINAL : The End of Newgrounds";
         battleComments = "So here they are, the two most renowned goody-two-shoes in Newgrounds. We\'ll see how easy it is to knock them off their high horses.";
      }
   }
   else if(charSelect[1] == 8)
   {
      if(levelID == 0)
      {
         arenaSelect = 11;
         charSelect[2] = 1;
         battleTitle = "1 of 4 : Virtual Brutality";
         battleComments = "If Tankman is gonna be the one to take out the menace Piconjo, he\'ll need to train hard. The virtual training begins with a hologram of local powerhouse, Alloy.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 5;
         charSelect[2] = 5;
         battleTitle = "2 of 4 : A Fork in the Warpath";
         battleComments = "It seems Tankman\'s training will have to be put on hold. Samurai Asshole is on a reckless rampage and needs to be subdued.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 2;
         charSelect[2] = 9;
         teamSelect[2] = 2;
         charSelect[3] = 6;
         teamSelect[3] = 2;
         battleTitle = "3 of 4 : Field Duty";
         battleComments = "Now a chance for some hands-on training. A potentially threatening alien creature has touched down in Newgrounds, and is under the guard of a lunatic who seems to have befriended him.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 4;
         charSelect[2] = 7;
         battleTitle = "FINAL : Ground Zero";
         battleComments = "It all comes down to this. One kill, and Tankman\'s sway within Newgrounds will surpass even Pico\'s. Hope he didn\'t smoke away all of his training.";
      }
   }
   else if(charSelect[1] == 9)
   {
      if(levelID == 0)
      {
         arenaSelect = 2;
         charSelect[2] = 6;
         battleTitle = "1 of 4 : Crash Site";
         battleComments = "Just steps out of Alien Hominid\'s ship, a local lifeform has descended upon him. No time to be an ambassador.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 8;
         charSelect[2] = 1;
         battleTitle = "2 of 4 : Spare Parts";
         battleComments = "Alien Hominid has managed to track down someone with a suit bearing technology as sophisticated as his crashed ship\'s. Maybe he could break it down for parts.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 7;
         charSelect[2] = 4;
         battleTitle = "3 of 4 : My Stereotype of Girl";
         battleComments = "Managing to translate bits and pieces of a human language, Alien Hominid has discovered a stigma that the narrow-eyed ones might have the technology to repair his ship.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 5;
         charSelect[2] = 5;
         battleTitle = "FINAL : Quoth the samurai, ARGH";
         battleComments = "At wits end, the hominid has decided to take out a rampaging threat in order to get on the side of anyone who might be able to help him.";
      }
   }
   else if(charSelect[1] == 10)
   {
      if(levelID == 0)
      {
         arenaSelect = 9;
         charSelect[2] = 8;
         battleTitle = "1 of 4 : Identity Theft";
         battleComments = "The first step in Convict\'s elaborate plan to crumble Newgrounds is to collect the form of a trusted figure in the area. Tankman will do.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 3;
         charSelect[2] = 3;
         teamSelect[2] = 2;
         charSelect[3] = 1;
         teamSelect[3] = 2;
         battleTitle = "2 of 4 : Ass Compactor";
         battleComments = "Trying to take a discrete route through a junkyard, Convict is flanked by two robotic pests. Maybe if he\'s sneaky, he can lure them under the trash compactor and save some time.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 4;
         charSelect[2] = 7;
         battleTitle = "3 of 4 : Passing the Torch";
         battleComments = "Piconjo has found out about Convict\'s warpath and is not interested in sharing the glory of toppling Newgrounds. He\'ll kill to preserve his role.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 10;
         charSelect[2] = 2;
         teamSelect[2] = 2;
         charSelect[3] = 4;
         teamSelect[3] = 2;
         charSelect[4] = 5;
         teamSelect[4] = 2;
         battleTitle = "FINAL : No Prisoner";
         battleComments = "It took three people to get Convict into a padded cell, but will they be able to keep him there? Here\'s doubting it. (Inexperienced players beware, this is easily the toughest predefined battle in NGR)";
      }
   }
   else if(charSelect[1] == 11)
   {
      if(levelID == 0)
      {
         arenaSelect = 6;
         charSelect[2] = 2;
         battleTitle = "1 of 4 : The Red Carpet";
         battleComments = "Not long after Hank wakes up, he\'s greated by two uzis to the back of his head, courtesy of one of NG\'s local heroes. They\'re awfully nice guns, though. Hank might want to borrow them...";
      }
      else if(levelID == 1)
      {
         arenaSelect = 10;
         charSelect[2] = 4;
         battleTitle = "2 of 4 : Sadness Avenger";
         battleComments = "Whoops. Seems Pico was quite beloved in this area, particular by the spicy tart known as Nene. Maybe Hank can squeeze some information out of this one, and find a way back to Nevada.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 1;
         charSelect[2] = 3;
         battleTitle = "3 of 4 : No Place Like Home";
         battleComments = "With a gun to the temple, Nene finally revealed a place called The Portal, capable of transporting people anywhere in the Flash world. Now Hank\'s only way home is guarded by the burly P-Bot.";
      }
      else if(levelID == 3)
      {
         henchKills = 0;
         arenaSelect = 12;
         charSelect[2] = 12;
         teamSelect[2] = 2;
         charSelect[3] = 12;
         teamSelect[3] = 2;
         charSelect[4] = 12;
         teamSelect[4] = 2;
         battleTitle = "WTF of 4 : Welcome Back";
         battleComments = "In Hank\'s absence, the henchmen were able to consolidate their numbers and organize a Hell of an ambush. Try to survive a gauntlet of faceless aggressors.";
      }
   }
   else if(charSelect[1] == 13)
   {
      if(levelID == 0)
      {
         arenaSelect = 1;
         charSelect[2] = 5;
         battleTitle = "1 of 4 : Ambush\'d";
         battleComments = "Not three steps through the portal, Fancy Pants Man found himself on the business end of a samurai sword. Seems unlikely that Samurai Asshole forged the invite, but he\'s an enemy all the same.";
      }
      else if(levelID == 1)
      {
         arenaSelect = 9;
         charSelect[2] = 3;
         battleTitle = "2 of 4 : Disassembly Line";
         battleComments = "It hardly seemed unplanned that Fancy Pants Man fell in the path of an enraged samurai. Someone was behind this, and Fancy will keep fighting until that fiend has no choice but to show his face and fight.";
      }
      else if(levelID == 2)
      {
         arenaSelect = 12;
         charSelect[2] = 11;
         teamSelect[2] = 2;
         battleTitle = "3 of 4 : We Don\'t Take Kindly";
         battleComments = "Having haxxed into the memory files of the immobilized P-Bot, Fancy learns that he was lured here by the ruling figures of NG. So against wholesome, non-violent gaming, they are, that they seek to kill anyone who embodies it.";
      }
      else if(levelID == 3)
      {
         arenaSelect = 6;
         charSelect[2] = 7;
         teamSelect[2] = 1;
         charSelect[3] = 2;
         teamSelect[3] = 2;
         charSelect[4] = 4;
         teamSelect[4] = 2;
         battleTitle = "4 of 4 : An Unlikely Friend";
         battleComments = "Now only the orchestraters of the scheme stand in the way. Odds once stacked against Fancy Pants turn when Piconjo joins his side. Seems that the dark villain spent much of his childhood as a carefree stickman, and understands Fancy\'s plight.";
      }
   }
   loadMatch();
   paused = true;
   attachMovie("preambleReport","battleReport",16001);
   charCount = 1;
   while(charCount <= numChars)
   {
      battleReport["char" + charCount]._x += (4 - numChars) * 55;
      battleReport["char" + charCount].portrait.gotoAndStop(_root.charSelect[charCount]);
      battleReport["char" + charCount].charNameText.text = _root.charNames[_root.charSelect[charCount]];
      charCount++;
   }
   battleReport.bannerText.text = battleTitle;
   battleReport.commentsText.text = battleComments;
   battleReport.tipsText.text = getRandomTip();
   charCount;
   while(charCount <= 4)
   {
      battleReport["char" + charCount].unloadMovie();
      charCount++;
   }
}
function playSoundOnce(chan, spec)
{
   if(!_root.preserveData.enableSFX)
   {
      return undefined;
   }
   if(!_root[chan + "Sound"])
   {
      _root[chan + "Sound"] = new Sound();
   }
   _root[chan + "Sound"].attachSound(spec);
   _root[chan + "Sound"].start(0,0);
}
soundArray = new Array();
soundArray = ["","exploSound","miss1","miss2","miss3","mortarSound","smallExploSound","cock","chomp","mGun3","shotgun","metalHit","bulletSound","chainsaw","scrape","samurai-grunt1","samurai-grunt2","samurai-grunt3","heavyBullet","alienBlast","bubble","landingEarthen","smallAlienBlast","drawSword","hydraulic","hydraulicBuild","hahPBot","hahPBotAlt","spring","plasma","deathPBot","deathPico","piconjo-grunt1","piconjo-grunt2","piconjo-grunt3","piconjo-death","tankman-death","nene-grunt1","nene-grunt2","nene-grunt3","nene-death","alloy-grunt1","alloy-grunt2","alloy-grunt3","alloy-death","salad-grunt1","salad-grunt2","salad-grunt3","salad-death","hubert","convict-death","samurai-death","jumpSound","morphSound","beepSound","tankLoop"];
