on(press){
   _root.attachMovie("endingReport","endingReport",16002);
   _root.endingReport._alpha = 0;
   _root.endingReport.gotoAndStop(_root.charSelect[1]);
   _root.earnedGG = _root.preserveData.difficulty * 200;
   _root.preserveData.groundsGold += _root.earnedGG;
   _root.endingReport.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 5;
      }
      else
      {
         this.earnedGGText.text = _root.earnedGG;
         this.bannerText.text = _root.preserveData.pname + " is King of the Portal!";
      }
   };
   _root.battleReport.onEnterFrame = function()
   {
      this._alpha -= 5;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
   charCount = 1;
   while(charCount <= _root.numChars)
   {
      _root.battleReport["char" + charCount].charNameText.text = "";
      _root.battleReport["char" + charCount].killsText.text = "";
      _root.battleReport["char" + charCount].dmgDealtText.text = "";
      _root.battleReport["char" + charCount].dmgTakenText.text = "";
      _root.battleReport["char" + charCount].survivalTimeText.text = "";
      charCount++;
   }
   _root.preserveData.levelID = 0;
   _root.levelID = 0;
   gotoAndStop(4);
}
