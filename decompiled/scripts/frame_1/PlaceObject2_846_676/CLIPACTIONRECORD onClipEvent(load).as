onClipEvent(load){
   function setDefaults()
   {
      this.curSong = 0;
      this.enableBGM = true;
      this.enableSFX = true;
      this.enableCam = true;
      this.mechanics = 3;
      this.difficulty = 2;
      this.groundsGold = 250;
      this.matchesWon = 0;
      this.matchesLost = 0;
      this.longCombo = 0;
      this.damageCombo = 0;
      this.survivalRecords = new Array();
      this.survivalRecords = [0,0,0,0,0,0,0,0,0,0,0,0,0,0];
      this.survivalBest = 0;
      this.trainingCompleted = false;
      this.challengeCompleted = new Array();
      this.challengeCompleted = [false,false,false,false,false,false,false,false,false,false,false,false,false];
      this.storyCompleted = new Array();
      this.storyCompleted = [false,false,false,false,false,false,false,false,false,false,false,false,false];
      this.customKeys = [0,[-2,-1,-3,-4,97,115,100],[-2,-1,-3,-4,106,107,108,0],[100,97,119,115,102,103,104,0],[49,50,51,52,53,54,55],[122,120,99,118,98,110,109]];
      this.numPlayers = 1;
      this.unlockPiconjo = false;
      this.unlockConvict = false;
      this.unlockJunkyard = false;
      this.unlockPaddedCell = false;
      this.unlockTrainingRoom = false;
      this.unlockOrbiter = false;
      this.unlockRegeneration = false;
      this.unlockSurvivalMode = false;
   }
   function playSong(songID)
   {
      this.storedSong = songID;
      trace("wants to play " + songID);
      if(songID == 0 || !this.enableBGM)
      {
         trace("But doesn\'t");
         stopAllSounds();
         this.curSong = 0;
         return undefined;
      }
      if(this.curSong != songID)
      {
         trace("Plays " + songID);
         stopAllSounds();
         this.curSong = songID;
         this.bgm.attachSound("bgm" + songID);
         this.bgm.start(0,9999);
      }
   }
   function saveAll()
   {
      trace("SAVES " + this.pname);
      _root.saveFile.data.enableBGM = this.enableBGM;
      _root.saveFile.data.enableSFX = this.enableSFX;
      _root.saveFile.data.enableCam = this.enableCam;
      _root.saveFile.data.mechanics = this.mechanics;
      _root.saveFile.data.difficulty = this.difficulty;
      _root.saveFile.data.pname = this.pname;
      _root.saveFile.data.groundsGold = this.groundsGold;
      _root.saveFile.data.matchesWon = this.matchesWon;
      _root.saveFile.data.matchesLost = this.matchesLost;
      _root.saveFile.data.longCombo = this.longCombo;
      _root.saveFile.data.damageCombo = this.damageCombo;
      _root.saveFile.data.survivalRecords = this.survivalRecords;
      _root.saveFile.data.survivalBest = this.survivalBest;
      _root.saveFile.data.trainingCompleted = this.trainingCompleted;
      _root.saveFile.data.storyCompleted = this.storyCompleted;
      _root.saveFile.data.challengeCompleted = this.challengeCompleted;
      _root.saveFile.data.customKeys = this.customKeys;
      _root.saveFile.data.unlockPiconjo = this.unlockPiconjo;
      _root.saveFile.data.unlockConvict = this.unlockConvict;
      _root.saveFile.data.unlockTrainingRoom = this.unlockTrainingRoom;
      _root.saveFile.data.unlockJunkyard = this.unlockJunkyard;
      _root.saveFile.data.unlockPaddedCell = this.unlockPaddedCell;
      _root.saveFile.data.unlockOrbiter = this.unlockOrbiter;
      _root.saveFile.data.unlockRegeneration = this.unlockRegeneration;
      _root.saveFile.data.unlockSurvivalMode = this.unlockSurvivalMode;
      _root.saveFile.flush();
   }
   function loadAll()
   {
      this.enableBGM = _root.saveFile.data.enableBGM;
      this.enableSFX = _root.saveFile.data.enableSFX;
      this.enableCam = _root.saveFile.data.enableCam;
      this.mechanics = _root.saveFile.data.mechanics;
      this.difficulty = _root.saveFile.data.difficulty;
      this.pname = _root.saveFile.data.pname;
      this.groundsGold = _root.saveFile.data.groundsGold;
      this.matchesWon = _root.saveFile.data.matchesWon;
      this.matchesLost = _root.saveFile.data.matchesLost;
      this.longCombo = _root.saveFile.data.longCombo;
      this.damageCombo = _root.saveFile.data.damageCombo;
      this.survivalRecords = _root.saveFile.data.survivalRecords;
      this.survivalBest = _root.saveFile.data.survivalBest;
      this.trainingCompleted = _root.saveFile.data.trainingCompleted;
      this.storyCompleted = _root.saveFile.data.storyCompleted;
      this.challengeCompleted = _root.saveFile.data.challengeCompleted;
      this.customKeys = _root.saveFile.data.customKeys;
      this.unlockPiconjo = _root.saveFile.data.unlockPiconjo;
      this.unlockConvict = _root.saveFile.data.unlockConvict;
      this.unlockTrainingRoom = _root.saveFile.data.unlockTrainingRoom;
      this.unlockJunkyard = _root.saveFile.data.unlockJunkyard;
      this.unlockPaddedCell = _root.saveFile.data.unlockPaddedCell;
      this.unlockOrbiter = _root.saveFile.data.unlockOrbiter;
      this.unlockRegeneration = _root.saveFile.data.unlockRegeneration;
      this.unlockSurvivalMode = _root.saveFile.data.unlockSurvivalMode;
      if(this.customKeys.length <= 4)
      {
         this.customKeys[4] = [49,50,51,52,53,54,55];
         this.customKeys[5] = [122,120,99,118,98,110,109];
      }
      else if(this.survivalRecords.length < 14)
      {
         this.survivalRecords.push(0);
         this.survivalRecords.push(0);
         this.survivalRecords.push(0);
      }
      _root.saveFile.flush();
   }
   this.setDefaults();
   this.bgm = new Sound();
   _root.saveFile = SharedObject.getLocal("saveFile","/");
   if(_root.saveFile.data.pname != undefined)
   {
      trace("LOADS" + this.pname);
      this.loadAll();
      _root.preloader.gotoAndStop(2);
   }
   this.restartTraining = false;
}
