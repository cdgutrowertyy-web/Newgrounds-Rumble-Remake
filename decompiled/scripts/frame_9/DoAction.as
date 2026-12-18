function displayStory(storyID)
{
   story.charName.text = charNames[storyID];
   story.bigPortrait.gotoAndStop(storyID);
   story.appearances.gotoAndStop(storyID);
   if(storyID == 1)
   {
      story.storyDescription.text = "The story of Alloy was born when a young boy discovered an alien robotic suit granting him immense power. Now he shares in the duty of keeping Newgrounds safe from villains.";
      story.pro1.text = "Fast attacks overall";
      story.pro2.text = "Versatile weapon pickup";
      story.con1.text = "Short-range attacks";
      story.con2.text = "Below-average health";
   }
   else if(storyID == 2)
   {
      story.storyDescription.text = "Pico\'s popped caps in many an ass to get to the top, and he\'s made a lot of enemies on the way up. As they gather their numbers, our red-headed hero will have to stay on his toes to defend his role as the face of Newgrounds.";
      story.pro1.text = "High aerial attack damage";
      story.pro2.text = "Above-average health";
      story.con1.text = "Poor crouch attacks";
      story.con2.text = "Short-range attacks overall";
   }
   else if(storyID == 3)
   {
      story.storyDescription.text = "Once a civil servant of Newgrounds, P-Bot is ready to become a contender. Tired of being the portal\'s doorman, he\'ll show the other brawlers what it really means to have brass balls.";
      story.pro1.text = "Excellent reach";
      story.pro2.text = "Excellent juggles";
      story.con1.text = "Slow attacks";
      story.con2.text = "Large target";
   }
   else if(storyID == 4)
   {
      story.storyDescription.text = "Long dismissed as a hanger-on in Pico\'s shadow, Nene has entered the battle for King of the Portal to prove that she\'s more than just the token girl saving the group from \'sausage party\' status.";
      story.pro1.text = "Strong attacks overall";
      story.pro2.text = "High health";
      story.con1.text = "Very slow air attacks";
      story.con2.text = "Slow attacks overall";
   }
   else if(storyID == 5)
   {
      story.storyDescription.text = "Samurai Asshole could not pass up the opportunity to hone his skills against the most feared figures of Newgrounds. Perhaps he will find the destroyer of his village among them.";
      story.pro1.text = "Strong attacks overall";
      story.pro2.text = "Great reach";
      story.con1.text = "Slow attacks overall";
      story.con2.text = "Weak projectile";
   }
   else if(storyID == 6)
   {
      story.storyDescription.text = "Salad Fingers isn\'t particularly aware that he\'ll soon have a lot of people trying to kill him. But due to some severe chemical imbalances, he\'ll become just as sturdy a competitor once people step into his comfort bubble.";
      story.pro1.text = "Incredible reach";
      story.pro2.text = "Good damage";
      story.con1.text = "Very slow";
      story.con2.text = "Low health";
   }
   else if(storyID == 7)
   {
      story.storyDescription.text = "The dark side of Newgrounds has been growing more numerous and brazen, sometimes appearing even on the front page. As Piconjo prepares for one final push, all of Newgrounds hangs in the balance.";
      story.pro1.text = "Strong attacks overall";
      story.pro2.text = "Good balance of traits";
      story.con1.text = "Slow attacks overall";
      story.con2.text = "Poor projectile";
   }
   else if(storyID == 8)
   {
      story.storyDescription.text = "As a bit of a newcomer to the Newgrounds team, Tankman will be a sure underdog. The others won\'t acknowledge that he\'s always been there, riding the big monochrome tank when they were nothing but concept sketches.";
      story.pro1.text = "Some very powerful attacks";
      story.pro2.text = "Some very stunning attacks";
      story.con1.text = "Tricky precision attacks";
      story.con2.text = "Somewhat slow";
   }
   else if(storyID == 9)
   {
      story.storyDescription.text = "Unable to communicate with the natives of the Newgrounds world, Alien Hominid was instantly viewed as a threat. If they won\'t give him a chance, he\'ll have to speak the universal language of biting their skulls in half.";
      story.pro1.text = "Wide attack range";
      story.pro2.text = "Balance of power / speed";
      story.con1.text = "Some slow & weak attacks";
      story.con2.text = "Mediocre health";
   }
   else if(storyID == 10)
   {
      story.storyDescription.text = "In the wake of Cassandra\'s slaughter, a new nemesis has risen to fill the deceased fear-monger\'s shoes. All the better, Pico\'s trigger finger was getting a little cramped anyway.";
      story.pro1.text = "Always has fresh attacks";
      story.pro2.text = "Balanced";
      story.con1.text = "No projectile of his own";
      story.con2.text = "Can\'t control transformation";
   }
   else if(storyID == 11)
   {
      story.storyDescription.text = "Nothing in Hank\'s world made sense, so when he found himself surrounded by the fierce inhabitants of the Newgrounds world, he didn\'t even skip a beat. He just kept doing what he does best.";
      story.pro1.text = "consecutive parries = bonuses";
      story.pro2.text = "Bidirectional crouch attacks";
      story.con1.text = "Parries don\'t stun";
      story.con2.text = "Overall slow";
   }
   else if(storyID == 13)
   {
      story.storyDescription.text = "Cordially invited to Free Ice Cream Day in the realm of Newgrounds, Fancy Pants Man couldn\'t help but grab the nearest portal over. But he\'ll quickly discover that Newgrounds is not a land of niceties or free ice cream.";
      story.pro1.text = "Very high hp";
      story.pro2.text = "Long reach";
      story.con1.text = "Slow recovery";
      story.con2.text = "Spastic control";
   }
}
stop();
maxSelect = 7;
charSelect = new Array();
charSelect = [0,1,2,3,4];
teamSelect = new Array();
teamSelect = [0,1,2,0,0];
charNames = new Array();
charNames = ["","Alloy","Pico","P-Bot","Nene","S\'asshole","Salad Fingers","Piconjo","Tankman","Alien Hominid","Convict","Hank","Henchman","Fancy Pants"];
