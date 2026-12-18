function AICharacterExists()
{
   ii = 2;
   while(ii <= _root.numChars)
   {
      if(_root["char" + ii].AIcontrolled)
      {
         return true;
      }
      ii++;
   }
   return false;
}
function behaveAI2()
{
   if(this.cullInput > 0)
   {
      return undefined;
   }
   this.lockLR = false;
   if(this.ySpeed > 0)
   {
      this.u = false;
   }
   if(this.wander > 0)
   {
      this.wander--;
      this.atEnd = this.l && this._x - this.moveSpeed < _root.segPoints[this.dSeg][0] || this.r && this._x + this.moveSpeed > _root.segPoints[this.dSeg][2];
      if(this.atEnd && this.ultDestText == "char")
      {
         this.wander = 0;
      }
   }
   if(this.dSeg != -1 && this.ySpeed >= 0)
   {
      this.aerialAttack = false;
   }
   this.AIcounter++;
   if(this.AIcounter > 999)
   {
      this.AIcounter = 0;
   }
   if(this.dSeg != this.lastDSeg)
   {
      if(this.lastDSeg == -1)
      {
         this.aerialAttack = false;
         this.u = false;
         if(this.ultDestText == "char" && _root["char" + this.ultDestID].dSeg != -1)
         {
            if(_root["char" + this.ultDestID].dSeg == this.dSeg)
            {
               this.destText = "char";
               this.destID = this.ultDestID;
            }
            else
            {
               this.destText = "seg";
               this.destID = _root["char" + this.ultDestID].dSeg;
               this.chooseNextSeg();
            }
         }
         else if(this.ultDest == "pickup")
         {
            this.chooseNextSeg();
         }
      }
      this.lastDSeg = this.dSeg;
   }
   if(this.destText == "char" && this.dSeg != -1 && this.dSeg != _root["char" + this.ultDestID].dSeg)
   {
      this.destText = "seg";
      this.destID = _root["char" + this.ultDestID].lastGroundSeg;
      if(!_root.member(this.dSeg,_root.paths[this.dSeg][_root["char" + this.ultDestID].lastGroundSeg]))
      {
         this.chooseNextSeg();
      }
   }
   if(_root.teams[this.team].length > 1 && this.dSeg != -1 && this.ultDestText == "char" && _root["char" + this.ultDestID].hitTest(this))
   {
      this.coincChar = 1;
      while(this.coincChar <= _root.teams[this.team].length)
      {
         if(_root["char" + _root.teams[this.team][this.coincChar]].id > this.id && _root["char" + _root.teams[this.team][this.coincChar]]._x > _root["char" + this.ultDestID]._x && this._x > _root["char" + this.ultDestID]._x - 40 && _root.segPoints[this.dSeg][0] + 10 < this._x)
         {
            this.l = true;
            this.lockLR = true;
         }
         this.coincChar++;
      }
   }
   if(this.destText == "char" && _root["char" + this.ultDestID].dSeg == -1)
   {
      this.l = false;
      this.r = false;
      this.lockLR = true;
   }
   if(this.AIcounter % 30 == 0 || this.ultDestText == "char" && _root["char" + this.ultDestID].hp <= 0)
   {
      this.nt = 1;
      while(this.nt <= _root.numChars)
      {
         if(this.team != _root["char" + this.nt].team && _root["char" + this.nt].hp > 0 && _root["char" + this.nt].hitTest(this.proxCheck))
         {
            this.ultDestText = "char";
            this.ultDestID = this.nt;
            this.destText = "seg";
            this.destID = _root["char" + this.nt].lastGroundSeg;
            this.chooseNextSeg();
            break;
         }
         this.nt++;
      }
   }
   if(this.AIcounter % 20 == 0 && (this.ultDestText == "seg" || this.ultDestText == ""))
   {
      _root.newDestChar(this.id,"unoccupied");
   }
   if(this.aerialAttack)
   {
      if(_root["char" + this.ultDestID]._x < this._x - this.idealDistance || this.ySpeed > 0 && this._x > _root.segPoints[this.lastDSeg][2] - this.ySpeed * 2 - 30)
      {
         this.l = true;
         this.r = false;
      }
      else if(_root["char" + this.ultDestID]._x > this._x + this.idealDistance || this.ySpeed > 0 && this._x < _root.segPoints[this.lastDSeg][0] + this.ySpeed * 2 + 30)
      {
         this.r = true;
         this.l = false;
      }
      else
      {
         this.l = false;
         this.r = false;
         if(_root["char" + this.ultDestID].hitTest(this.proxCheck))
         {
            if(random(2) == 0)
            {
               this.freshS = true;
               this.lastPressed = "ks";
               this.ks = true;
            }
            else
            {
               this.freshD = true;
               this.lastPressed = "kd";
               this.kd = true;
            }
         }
      }
   }
   else if(this.ultDestText == "pickup" && _root["pu" + this.ultDestID].dSeg == this.dSeg)
   {
      if(_root["pu" + this.ultDestID]._x + 10 < this._x)
      {
         this.l = true;
         this.r = false;
      }
      else if(_root["pu" + this.ultDestID]._x - 10 > this._x)
      {
         this.l = false;
         this.r = true;
      }
      else
      {
         this.l = false;
         this.r = false;
      }
   }
   else if(this.destText == "seg" && this.dSeg != this.destID)
   {
      if(this.dSeg == -1 && this.ultDestText == "char" && this.proxCheck.hitTest(_root["char" + this.ultDestID]) && (_root.preserveData.difficulty == 3 || _root.preserveData.difficulty == 2 && Math.random() < 0.22))
      {
         this.ka = false;
         this.lastPressed = "ks";
         this.freshS = true;
         this.freshKS = true;
         this.ks = true;
      }
      if(!_root.member(this.dSeg,_root.paths[this.dSeg][this.destID]))
      {
         this.chooseNextSeg();
      }
      this.d = false;
      this.ka = false;
      if(this.ultDestText == "char" && this.AIcounter % 4 == 0 && (this.dSeg != -1 || this.within))
      {
         if(_root["char" + this.ultDestID].lastGroundSeg != this.destID && _root.member(_root["char" + this.ultDestID].lastGroundSeg,_root.paths[this.lastGroundSeg][_root["char" + this.ultDestID].lastGroundSeg]))
         {
            this.destID = _root["char" + this.ultDestID].lastGroundSeg;
            this.chooseNextSeg();
         }
      }
      if(this.destID == undefined)
      {
         trace("recognized as undefined");
         if(this.dSeg != -1 && this.dSeg != undefined)
         {
            this.destID = this.dSeg;
         }
         else if(this.lastDSeg != -1 && this.lastDSeg != undefined)
         {
            this.destID = this.lastDSeg;
         }
         else
         {
            trace("One would hope it never comes to this.");
            this.destID = 1;
         }
      }
      this.updateDest();
      if(this.dSeg != this.destID && this.dSeg != this.lastDSeg && this.dSeg != -1)
      {
         this.chooseNextSeg();
      }
      if(this.dSeg != -1 && this.dSeg != undefined && this.dSeg != "NaN")
      {
         this.closeX = _root.segPoints[this.destID][2];
         this.closeY = _root.segPoints[this.destID][3];
         if(Math.abs(Math.abs(_root.segPoints[this.dSeg][2] + _root.segPoints[this.dSeg][0]) / 2 - _root.segPoints[this.destID][0]) < this.closeX)
         {
            this.closeX = _root.segPoints[this.destID][0];
            this.closeY = _root.segPoints[this.destID][1];
         }
      }
      if(this.dSeg >= 0)
      {
         this.cullInput = 0;
         if(this.dSeg != this.destID)
         {
            this.u = false;
            this.updateDest();
            this.atEnd = this.l && this._x - this.moveSpeed < _root.segPoints[this.dSeg][0] || this.r && this._x + this.moveSpeed > _root.segPoints[this.dSeg][2];
            if(this.withinSeg(this.destID,10) && this.lift > 0)
            {
               trace("new jump");
               if(this.sep > 0)
               {
                  this._xscale = - Math.abs(this._xscale);
                  this.r = false;
               }
               else
               {
                  this._xscale = Math.abs(this._xscale);
                  this.l = false;
               }
               this.u = true;
            }
            else if(this.withinSeg(this.destID,this.lift / 2) && this.lift > 100 && !(_root.seg1.hitTest(this._x + _root.signOf(this._xscale) * this.moveSpeed,this._y,true) && _root.seg1.hitTest(this._x + _root.signOf(this._xscale) * this.moveSpeed,this._y - this.moveSpeed,true)))
            {
               if(this.sep > 0)
               {
                  this.l = false;
                  this.r = true;
               }
               else
               {
                  this.l = true;
                  this.r = false;
               }
            }
            else if(this.lift > Math.abs(this._x - this.closeX) && (this.l || this.r) || this.atEnd && (this.lift > 0 || !this.within()))
            {
               if(this.sep > 0)
               {
                  this._xscale = - Math.abs(this._xscale);
                  this.r = false;
               }
               else
               {
                  this._xscale = Math.abs(this._xscale);
                  this.l = false;
               }
               this.u = true;
            }
            else if(this._x > this.closeX && (!(this.l || this.r) || this._x > _root.segPoints[this.destID][2]))
            {
               this.l = true;
               this.r = false;
               this.lockLR = true;
            }
            else if(this._x < this.closeX && (!(this.l || this.r) || this._x < _root.segPoints[this.destID][0]))
            {
               this.l = false;
               this.r = true;
               this.lockLR = true;
            }
            else if(this.atEnd)
            {
               this.locomoteX(this._xscale / 10);
            }
            else if(this.voluntaryWait <= 0 && !this.l && !this.r)
            {
               if(this._x < _root.segPoints[this.destID][0])
               {
                  this.l = false;
                  this.r = true;
               }
               else if(this._x > _root.segPoints[this.destID][2])
               {
                  this.l = true;
                  this.r = false;
               }
            }
            else if(this.voluntaryWait > 0)
            {
               trace("l " + this.l + "    r " + this.r);
               trace("voluntary wait " + this.voluntaryWait);
            }
         }
         else if(this.ultDestText == "seg")
         {
            this.l = false;
            this.r = false;
            if(this.dSeg != this.ultDestID)
            {
               this.chooseNextSeg();
            }
            else
            {
               this.ultDestID = 1;
               this.destID = 1;
               if(this.ultDestText == "seg")
               {
                  this.ultDestText = "";
               }
               this.destText = "";
            }
         }
      }
      else if(this.dSeg == -1)
      {
         if((this.ySpeed > 6 || this.within()) && (_root.segPoints[this.destID][1] + _root.segPoints[this.destID][3]) / 2 < this._y - 20)
         {
            this.retreat = (_root.segPoints[this.lastGroundSeg][0] + _root.segPoints[this.lastGroundSeg][2]) / 2;
            if(this.retreat > this._x)
            {
               this.l = false;
               this.r = true;
            }
            else
            {
               this.l = true;
               this.r = false;
            }
         }
         else if(this.sep > this.moveSpeed * 1.2)
         {
            this.l = true;
            this.r = false;
         }
         else if(this.sep < (- this.moveSpeed) * 1.2)
         {
            this.l = false;
            this.r = true;
         }
         else
         {
            this.l = false;
            this.r = false;
         }
         if(!this.unobstructed(0,2,this.dSeg))
         {
            trace("Colliding/landing");
            this.l = false;
            this.r = false;
         }
      }
   }
   else if(this.ultDestText == "char")
   {
      if(this.AIcounter % 50 == 0 && this.intel > random(150) && this.transformTimeline == undefined)
      {
         this.pups = 1;
         while(this.pups <= _root.numPickups)
         {
            if(_root["pu" + this.pups]._currentframe > 3)
            {
               if(_root["pu" + this.pups]._currentframe == 5 && this.hp > this.maxhp - 20)
               {
                  break;
               }
               this.ultDestID = this.pups;
               this.ultDestText = "pickup";
               this.destText = "seg";
               this.destID = _root["pu" + this.pups].dSeg;
               this.chooseNextSeg();
            }
            this.pups++;
         }
      }
      this.ks = false;
      this.kd = false;
      this.freshD = false;
      this.freshS = false;
      this.lastPressed = "";
      if(Math.abs(this._x - _root["char" + this.ultDestID]._x) < 15 && Math.abs(this._y - _root["char" + this.ultDestID]._y) < 30 && !this.lockLR)
      {
         this.d = false;
         this.wander = Math.floor(random(100 - this.agg) / 6 + 5);
      }
      if((this.charIn._currentframe < 20 && this.agg > random(100) && this.AIcounter % 3 == 0 || this.agg > random(100) && this.charIn._currentframe >= 20) && _root["char" + this.ultDestID].hitTest(this.proxCheck) && this.wander <= 0)
      {
         if(this.charIn._currentframe == 5 && _root["part" + _root.recentPart].isBlock && _root["part" + _root.recentPart]._currentframe <= 2 && this.intel > random(80) && Math.abs(this._x - _root["char" + this.ultDestID]._x) < this.idealDistance + _root["char" + this.ultDestID].idealDistance / 8)
         {
            this.ka = false;
            this.lastPressed = "ks";
            this.freshS = true;
            this.ks = true;
         }
         else if((this.charIn._currentframe == 5 && (this.fear > random(60) || _root["char" + this.ultDestID].charIn._currentframe >= 20) || ((this.AIcounter % 4 == 0 || this.charIn._currentframe == 5) && this.intel > random(100) && (_root["char" + this.ultDestID].rageMode > 0 || _root["char" + this.ultDestID].invincibility > 0) || this.fear > random(70) && random(3) == 0) || this._charIn._currentframe <= 7 && random(this.fear) > random(this.agg) && _root["char" + this.ultDestID].charIn._currentframe >= 20) && !this.invincibility > 0 && this.blockStamina > 40 && !(_root["char" + this.ultDestID].charIn._currentframe == 5 && random(3) < 2))
         {
            this.ka = true;
            this.d = false;
            this.lockLR = true;
         }
         else if(_root["lb" + this.id]._currentframe < _root["lb" + this.id].pummelBar._currentframe && this.charIn._currentframe == 5)
         {
            this.ka = true;
            this.d = false;
            this.lockLR = true;
         }
         else
         {
            this.ka = false;
            if(random(2) == 1)
            {
               this.lastPressed = "ks";
               this.freshS = true;
               this.ks = true;
            }
            else
            {
               this.lastPressed = "kd";
               this.freshD = true;
               this.kd = true;
            }
         }
         if(AIcounter % 20 == 0 && this.dSeg != -1 && random(5) == 0)
         {
            this.d = true;
         }
         else if(AIcounter % 50 == 0 && random(4) == 0 && this.charIn._currentframe == 24 || this.destText == "seg" && this.dSeg != this.destID)
         {
            this.d = false;
         }
      }
      else if(this.wander > 0 && this.wander < 30 && this.Math.abs(this._x - _root["char" + this.ultDestID]._x) < 30 && Math.abs(this._y - _root["char" + this.ultDestID]._y) < 30)
      {
         if(this.dSeg != -1)
         {
            if(this.dSeg != -1 && this._x - _root.segPoints[this.dSeg][0] < 20)
            {
               this.l = false;
               this.r = true;
               this.lockLR = true;
            }
            else if(this.dSeg != -1 && _root.segPoints[this.dSeg][2] - this._x < 20)
            {
               this.l = true;
               this.r = false;
               this.lockLR = true;
            }
            else if(this._x > _root["char" + this.ultDestID]._x && _root.segPoints[this.dSeg][2] - this._x - this.moveSpeed >= 20)
            {
               this.l = false;
               this.r = true;
               this.lockLR = true;
            }
            else if(this._x < _root["char" + this.ultDestID]._x && this._x - _root.segPoints[this.dSeg][0] - this.moveSpeed >= 20)
            {
               this.l = true;
               this.r = false;
               this.lockLR = true;
            }
            else
            {
               this.l = false;
               this.r = false;
               this.wander = 0;
            }
         }
      }
      else if(!_root["char" + this.ultDestID].hitTest(this.proxCheck) && !this.hitTest(_root["char" + this.ultDestID].proxCheck))
      {
         this.d = false;
         this.kd = false;
         if(this.intel > random(100) || this.agg > random(100))
         {
            this.ka = false;
         }
      }
      if(this.dSeg == -1 && this.hurtFrames <= 0 && this.hp > 0)
      {
         if(this.lastGroundSeg != -1)
         {
            this.lastGroundSeg != -1;
            this.segMid = (_root.segPoints[this.lastGroundSeg][0] + _root.segPoints[this.lastGroundSeg][2]) / 2;
            if(Math.abs(this._x - this.segMid) < 50)
            {
               this.l = false;
               this.r = false;
               this.lockLR = true;
            }
            else if(this._x > this.segMid)
            {
               this.l = true;
               this.r = false;
               this.lockLR = true;
            }
            else
            {
               this.l = false;
               this.r = true;
               this.lockLR = true;
            }
         }
      }
      if(_root["char" + this.ultDestID].dSeg == -1)
      {
         if(!this.lockLR && (this.agg + this.intel / 1.5 > random(150) && this.AIcounter % 5 == 0))
         {
            if(_root["char" + this.ultDestID]._x < this._x - 60 && this.l)
            {
               this.l = true;
               this.r = false;
            }
            else if(_root["char" + this.ultDestID]._x > this._x + 60 && this.r)
            {
               this.r = true;
               this.l = false;
            }
            else if(_root["char" + this.ultDestID].ySpeed < 0 && this._y - _root["char" + this.ultDestID]._y < 155 && !this._y < _root["char" + this.ultDestID]._y && this.dSeg != -1 && _root["char" + this.ultDestID].withinSeg(this.dSeg,-30))
            {
               this.l = false;
               this.r = false;
               this.u = true;
               this.destText = "char";
               this.destID = this.ultDestID;
               this.aerialAttack = true;
            }
         }
      }
      if(this.dSeg != -1 && _root["char" + this.ultDestID].dSeg != -1 && this.dSeg != _root["char" + this.ultDestID].dSeg)
      {
         this.chooseNextSeg();
         this.destText = "seg";
      }
      else if(this.dSeg == _root["char" + this.ultDestID].dSeg)
      {
         this.destText = "char";
         this.destID = this.ultDestID;
         if(this._x < _root["char" + this.ultDestID]._x)
         {
            this._xscale = Math.abs(this._xscale);
         }
         else
         {
            this._xscale = - Math.abs(this._xscale);
         }
         if(!this.lockLR && (this.l || this.r || this.agg > random(100) && this.AIcounter % 10 == 0))
         {
            if(_root["char" + this.ultDestID]._x < this._x - 35 && this.l || !this.proxCheck.hitTest(_root["char" + this.ultDestID]) && this._x > _root["char" + this.ultDestID]._x)
            {
               this.l = true;
               this.r = false;
            }
            else if(_root["char" + this.ultDestID]._x > this._x + 35 && this.r || !this.proxCheck.hitTest(_root["char" + this.ultDestID]) && this._x < _root["char" + this.ultDestID]._x)
            {
               this.r = true;
               this.l = false;
            }
            else
            {
               this.l = false;
               this.r = false;
            }
         }
      }
   }
   if(this.proPickup == 1)
   {
      this.kd = false;
   }
   else if(this.proPickup > 1 && this.ultDestText == "char")
   {
      if(Math.abs(this._y - _root["char" + this.ultDestID]._y) < 60 && (this.AIcounter % 30 > 9 && this.intel + this.agg > random(200) || this.intel + this.agg > 160 || this.charIn._currentframe == 25 && (random(2) == 0 || this.intel + this.agg > random(200))) && _root.signOf(_root["char" + this.ultDestID]._x - this._x) == _root.signOf(this._xscale))
      {
         this.kd = true;
         if(this.dSeg != -1)
         {
            this.l = false;
            this.r = false;
            this.lockLR = true;
         }
      }
      else
      {
         this.kd = false;
      }
   }
   if(this.ultDestText == "pickup")
   {
      this.ka = false;
      this.d = false;
      if(this.destText == "seg" && this.dSeg == this.destID)
      {
         this.chooseNextSeg();
      }
      if(this.destText != "seg")
      {
         this.destText = "seg";
         this.destID = _root["pu" + this.ultDestID].dSeg;
         this.chooseNextSeg();
      }
      if(this.AIcounter % 5 == 0 && (this.intel > random(100) || this.agg > random(100)) && _root["pu" + this.ultDestID]._currentframe <= 3)
      {
         this.ultDestText = "seg";
         this.ultDestID = random(_root.numSegs) + 1;
      }
   }
   if(Math.abs(this._x - this.latelyX) > 75 || Math.abs(this._y - this.latelyY) > 75)
   {
      this.boredom = 0;
      this.latelyX = this._x;
      this.latelyY = this._y;
   }
   else
   {
      if(_root["lb" + this.id].pummelBar._currentframe > _root["lb" + this.id]._currentframe || this.ultDestText == "char" && _root["lb" + this.ultDestID].pummelBar._currentframe > _root["lb" + this.ultDestID]._currentframe)
      {
         this.boredom++;
      }
      else
      {
         this.boredom += 3;
      }
      if(this.boredom + this.fear > this.agg + 90)
      {
         trace("BORED (" + this.id + ")");
         this.ka = false;
         this.l = false;
         this.r = false;
         this.u = false;
         this.d = false;
         this.freshKS = true;
         this.freshKD = true;
         this.ks = false;
         this.kd = false;
         this.boredom /= 3;
         this.a = false;
         this.rndPickup = random(_root.numPickups) + 1;
         if(this.intel > random(100) && this.hp < this.maxhp && _root["pu" + this.rndPickup]._currentframe >= 4)
         {
            this.ultDestText = "pickup";
            this.ultDestID = _root["pu" + this.rndPickup].dSeg;
            this.chooseNextSeg();
            trace("changes interest to pickup on " + this.ultDestID);
         }
         else if(this.agg > random(100) || this.ultDestText != "char")
         {
            _root.newDestChar(this.id,"boredom");
            trace("changes interest to character " + this.ultDestID);
         }
         else
         {
            this.wander = 150;
            this.ultDestText = "seg";
            this.ultDestID = this.lastGroundSeg;
            do
            {
               this.ultDestID = random(_root.numSegs) + 1;
            }
            while(this.ultDestID == this.lastGroundSeg && _root.numSegs > 1);
            trace("changes interest to platform " + this.ultDestID);
         }
      }
   }
   if(this.dSeg != -1 && !_root["seg" + this.dSeg].hitTest(this._x,this._y + 2,true))
   {
      trace("NOT HITTING OWN SEG (" + this.dSeg + ")");
   }
   if(this.dSeg == -1 && _root.preserveData.difficulty >= 2 && random(100) < _root.preserveData.difficulty * 40 - 75)
   {
      this.lastA = _root.matchDuration - 1;
      this.ka = true;
   }
}
function camZoom()
{
   if(winningTeam > 0)
   {
      desiredScale = 100;
   }
   else if(!_root.preserveData.enableCam || _root.battleReport)
   {
      return undefined;
   }
   if(medalTime > 0)
   {
      medalTime--;
   }
   if(_root._xscale <= 100)
   {
      maxZoom = 0;
      maxX /= 2;
      maxY /= 3;
   }
   else if(Math.abs(maxZoom) > 0.1)
   {
      maxZoom /= 1.05;
   }
   leftMost = 999;
   rightMost = -999;
   topMost = 999;
   bottomMost = -999;
   pllps = 1;
   while(pllps <= _root.numChars)
   {
      if(_root["char" + pllps].hp > 0)
      {
         if(_root["char" + pllps]._x < leftMost)
         {
            leftMost = _root.numBetween(_root["char" + pllps]._x,1,649);
         }
         if(_root["char" + pllps]._x > rightMost)
         {
            rightMost = _root.numBetween(_root["char" + pllps]._x,1,649);
         }
         if(_root["char" + pllps]._y < topMost)
         {
            topMost = _root.numBetween(_root["char" + pllps]._y,1,449);
         }
         if(_root["char" + pllps]._y > bottomMost)
         {
            bottomMost = _root.numBetween(_root["char" + pllps]._y,1,449);
         }
         if(_root["char" + pllps].charIn._currentframe >= 8 && _root["char" + pllps].charIn._currentframe <= 10)
         {
            someoneGotHit = true;
         }
      }
      pllps++;
   }
   lastCamZoom--;
   if(winningTeam > 0)
   {
      desiredScale = 100;
   }
   else if(Math.abs(leftMost - rightMost) > Math.abs(topMost - bottomMost) * 1.44444)
   {
      perfectScale = 200 - Math.abs(leftMost - rightMost) / 2;
      if(perfectScale - _root._xscale > 10 || perfectScale - _root._xscale < -30 || lastCamZoom > 0 || perfectScale < desiredScale && perfectScale < 120)
      {
         lastCamZoom = 5;
         maxZoom += _root.signOf(perfectScale - _root._xscale) * 0.5;
         if(maxZoom > 5)
         {
            maxZoom = 5;
         }
         if(Math.abs(perfectScale - _root._xscale) > Math.abs(maxZoom))
         {
            desiredScale = _root.numBetween(this._xscale + maxZoom,100,200);
         }
         else
         {
            desiredScale = (perfectScale + _root._xscale) / 2;
         }
      }
   }
   else if(perfectScale - _root._xscale > 10 || perfectScale - _root._xscale < -30 || lastCamZoom > 0)
   {
      lastCamZoom = 5;
      perfectScale = 200 - Math.abs(topMost - bottomMost) / 1.15;
      maxZoom += _root.signOf(perfectScale - _root._xscale) * 0.5;
      if(maxZoom > 5)
      {
         maxZoom = 5;
      }
      if(Math.abs(perfectScale - _root._xscale) > Math.abs(maxZoom))
      {
         desiredScale = _root.numBetween(this._xscale + this.maxZoom,100,200);
      }
      else
      {
         desiredScale = (perfectScale + _root._xscale) / 2;
      }
   }
   canZoom = Math.abs(perfectScale - desiredScale) >= 5;
   anyLarge = 1;
   while(anyLarge <= _root.numChars)
   {
      if(_root["char" + anyLarge].heavy > 0 || _root.pauseMenu._visible || _root.winningTeam > 0)
      {
         desiredScale = 100;
         canZoom = true;
         break;
      }
      anyLarge++;
   }
   if(_root.arenaSelect == 12 || _root.medalTime > 0)
   {
      desiredScale = 100;
      canZoom = true;
   }
   if(canZoom)
   {
      rLeftMost = leftMost;
      rRightMost = rightMost;
      rTopMost = topMost;
      rBottomMost = bottomMost;
      desiredScale = _root.numBetween(desiredScale,100,200);
      if(Math.abs(desiredScale - _root._xscale) > 10)
      {
         _root._xscale = (desiredScale + _root._xscale) / 2;
      }
      else
      {
         _root._xscale = desiredScale;
         maxZoom /= 1.14;
         lastCamZoom = 0;
         someoneGotHit = false;
      }
      _root._yscale = _root._xscale;
   }
   perfectX = _root.numBetween((- (leftMost + rightMost) / 2) * (_root._xscale / 100) + 650 / (_root._xscale / 100),- (650 * (_root._xscale / 100) - 650),0);
   perfectY = _root.numBetween((- (topMost + bottomMost) / 2) * (_root._xscale / 100) + 450 / (_root._xscale / 100) + (Math.abs(_root._xscale - 150) + Math.abs(_root._xscale - 120)) / 1.5,- (450 * (_root._xscale / 100) - 450),0);
   lastCamPan--;
   if(Math.abs(perfectX - _root._x) > 50 || Math.abs(perfectY - _root._y) > 30 || lastCamPan > 0)
   {
      lastCamPan = 5;
      maxX += _root.signOf(perfectX - _root._x) / 4 + (perfectX - _root._x) / 33;
      maxY += _root.signOf(perfectY - _root._y) / 4 + (perfectY - _root._y) / 22;
      if(Math.abs(maxX) > Math.abs(_root._x - perfectX))
      {
         maxX /= 3;
      }
      if(Math.abs(maxY) > Math.abs(_root._y - perfectY))
      {
         maxY /= 3;
      }
      if(Math.abs(maxX) < 3 && Math.abs(_root._x - perfectX) < 3)
      {
         maxX = 0;
         desiredX = perfectX;
      }
      else
      {
         desiredX = _root.numBetween(_root._x + maxX,- (650 * (_root._xscale / 100) - 650),0);
      }
      if(Math.abs(maxY) < 3 && Math.abs(_root._y - perfectY) < 3)
      {
         maxY = 0;
         desiredY = perfectY;
      }
      else
      {
         desiredY = _root.numBetween(_root._y + maxY,- (450 * (_root._xscale / 100) - 450),0);
      }
      if(desiredX == perfectX && desiredY == perfectY)
      {
         lastCamPan = 0;
      }
      _root._x = desiredX;
      _root._y = desiredY;
   }
   else
   {
      maxX /= 3;
      maxY /= 3;
   }
   _root._x = _root.numBetween(_root._x,- (650 * (_root._xscale / 100) - 650),0);
   _root._y = _root.numBetween(_root._y,- (450 * (_root._xscale / 100) - 450),0);
   fcc = 1;
   while(fcc <= _root.numChars)
   {
      if(_root["char" + fcc].dSeg == -1)
      {
         fcc2 = 1;
         while(fcc2 <= _root.numSegs)
         {
            if(_root["seg" + fcc2].hitTest(_root["char" + fcc]._x,_root["char" + fcc]._y,true))
            {
               fcc3 = 1;
               while(fcc3 <= 10)
               {
                  if(!_root["seg" + fcc2].hitTest(_root["char" + fcc]._x + fcc3 / 3,_root["char" + fcc]._y - fcc3,true))
                  {
                     _root["char" + fcc]._x += fcc / 3;
                     _root["char" + fcc]._y -= fcc3;
                     fcc2 = 99;
                     fcc = 99;
                     break;
                  }
                  fcc3++;
               }
            }
            fcc2++;
         }
      }
      fcc++;
   }
   _root["char" + fcc].prevSeg = _root["char" + fcc].dSeg;
   if(_root.screenShake > 0)
   {
      _root._y = _root.screenShake % 10 - 5;
      _root.screenShake--;
   }
   _root.medal_popup._xscale = 100 / (_root._xscale / 100);
   _root.medal_popup._yscale = 100 / (_root._yscale / 100);
   _root.medal_popup._y = Math.abs(_root.medal_popup._y) + 40 / _root._yscale;
   alGUI = 1;
   while(alGUI <= _root.numChars)
   {
      _root["lb" + alGUI]._xscale = 100 / (_root._xscale / 100);
      _root["lb" + alGUI]._xscale -= Math.abs(_root["lb" + alGUI]._xscale) * 2 * (alGUI % 2 == 0);
      _root["lb" + alGUI]._yscale = Math.abs(_root["lb" + alGUI]._xscale);
      _root["lb" + alGUI]._x = (- _root._x) / (_root._xscale / 100) + _root["lb" + alGUI].birthX / (_root._xscale / 100);
      _root["lb" + alGUI]._y = (- _root._y) / (_root._yscale / 100) + _root["lb" + alGUI].birthY / (_root._yscale / 100);
      _root["bs" + alGUI]._xscale = 100 / (_root._xscale / 100);
      _root["bs" + alGUI]._yscale = _root["bs" + alGUI]._xscale;
      _root["bs" + alGUI]._x = (- _root._x) / (_root._xscale / 100) + _root["bs" + alGUI].birthX / (_root._xscale / 100);
      _root["bs" + alGUI]._y = (- _root._y) / (_root._yscale / 100) + _root["bs" + alGUI].birthY / (_root._yscale / 100);
      if(_root["char" + alGUI].curComboID > 0)
      {
         _root["part" + _root["char" + alGUI].curComboID]._x = _root["char" + alGUI]._x - 37 * (_root["char" + alGUI]._yscale / 100);
         _root["part" + _root["char" + alGUI].curComboID]._y = _root["char" + alGUI]._y - 100 * (_root["char" + alGUI]._yscale / 100);
         _root["part" + _root["char" + alGUI].curComboID]._xscale = 100 / (_root._xscale / 100);
         _root["part" + _root["char" + alGUI].curComboID]._yscale = _root["part" + _root["char" + alGUI].curComboID]._xscale;
      }
      alGUI++;
   }
}
function autoQual()
{
   if(qualDelay <= 0)
   {
      if(diff < 40 && remDiff < 40)
      {
         qualityUp();
         qualDelay = 50;
      }
      else if(diff > 60 && remDiff > 60)
      {
         qualityDown();
         qualDelay = 50;
      }
   }
   else
   {
      qualDelay--;
   }
   remDiff = diff;
}
function qualityUp()
{
   if(_quality == "MEDIUM")
   {
      _quality = "HIGH";
   }
   else if(_quality == "LOW")
   {
      _quality = "MEDIUM";
   }
}
function qualityDown()
{
   if(_quality == "HIGH")
   {
      _quality = "MEDIUM";
   }
   else if(_quality == "MEDIUM")
   {
      _quality = "LOW";
   }
}
function checkForHits2(charID, charFrame)
{
   charFrame -= 20;
   for(l in this.hitFrames[charFrame])
   {
      if(this.hitFrames[charFrame][l][0] == this.charIn.spriteIn._currentframe)
      {
         if(this.hitFrames[charFrame][l][2] > 3)
         {
            _root.playSoundOnce("hit" + this.id,"miss2");
         }
         this.hit = 1;
         while(this.hit <= _root.numChars)
         {
            if(_root["char" + this.hit].team != this.team && _root["char" + this.hit].hitTest(this) && _root["char" + this.hit].hp > 0 && _root["char" + this.hit]._y > 30 && this._y > 30)
            {
               if(this.charIn.spriteIn.hitCore.hitTest(_root["char" + this.hit].charIn.hitCore))
               {
                  if(_root["char" + this.hit].charIn._currentframe == 5 && this._xscale != _root["char" + this.hit]._xscale && _root["char" + this.hit].blockStamina > 30)
                  {
                     if(_root["char" + this.hit]._currentframe == 11)
                     {
                        _root["char" + this.hit].goto(5,_root["char" + this.hit].charIn.spriteIn._currentframe % _root["char" + this.hit].charIn.spriteIn._totalframes + 1,true);
                     }
                     _root.playSoundOnce("hit" + this.id,"block");
                     _root["char" + this.hit].charIn._x = _root["char" + this.hit].ciBirthX - 3.5;
                     this.xSpeed -= this.hitFrames[charFrame][l][3] / 8 * _root.signOf(this._xscale);
                     if(_root["char" + this.hit].heavy < 20)
                     {
                        _root["char" + this.hit].xSpeed += this.hitFrames[charFrame][l][3] / 4 * _root.signOf(this._xscale) / 15;
                        if(Math.abs(this._x - _root["char" + this.hit]._x) < this.idealDistance)
                        {
                           _root["char" + this.hit].xSpeed += 5 * _root.signOf(_root["char" + this.hit]._x - this._x);
                           _root["char" + this.hit].locomoteX(12 * _root.signOf(_root["char" + this.hit]._x - this._x));
                        }
                     }
                     this.px = this._x + (this.idealDistance - 10 + random(20)) * _root.signOf(this._xscale);
                     this.py = this._y - 35 + random(20) - (this._y - _root["char" + this.hit]._y) / 2;
                     _root.createPart(24,this.px,this.py,- this._xscale,0,0,_root.playOnceParticle);
                     _root["part" + _root.recentPart].isBlock = true;
                     _root["char" + this.hit].blockStamina -= this.hitFrames[charFrame][l][2] * _root["char" + this.hit].shieldSoftness;
                     if(_root["char" + this.hit].blockStamina >= 30)
                     {
                        _root["bs" + this.hit].gotoAndPlay(2);
                     }
                     else
                     {
                        _root["bs" + this.hit].gotoAndStop(1);
                        _root.blockStamina = -80;
                     }
                  }
                  else
                  {
                     if(!((_root["char" + this.hit].charIn._currentframe == 4 || _root["char" + this.hit].charIn._currentframe == 10) && _root["char" + this.hit].hp > 0 && _root.matchDuration - _root["char" + this.hit].lastA <= 3 && _root["char" + this.hit].lastA != -1))
                     {
                        this.lastStrikeHit = true;
                        _root["char" + this.hit].lastA -= 2;
                        if(this.id == 1 || this.hit == 1 && !_root.preserveData.numPlayers >= 2)
                        {
                           _root.pauseFor = 4;
                        }
                        this.px = this._x + (this.idealDistance - 10 + random(20)) * _root.signOf(this._xscale);
                        this.py = this._y - 35 + random(20) - (this._y - _root["char" + this.hit]._y) / 2;
                        if(this.hitFrames[charFrame][l][2] <= 5)
                        {
                           _root.createPart(8,this.px,this.py,this._xscale,0,0,_root.playOnceParticle);
                        }
                        else
                        {
                           _root.createPart(23,this.px,this.py,this._xscale,0,0,_root.playOnceParticle);
                        }
                        this.swapDepths(this.id + 10);
                        _root["char" + this.hit].swapDepths(_root["char" + this.hit].id);
                        if(this.AIcontrolled)
                        {
                           this.damageLead += this.hitFrames[charFrame][l][2];
                        }
                        else if(_root["char" + this.hit].AIcontrolled)
                        {
                           _root["char" + this.hit].damageLead -= this.hitFrames[charFrame][l][2];
                        }
                        _root["char" + this.hit].sinceLastHit = 0;
                        _root["char" + this.hit]._xscale = (- _root.signOf(this._xscale)) * Math.abs(_root["char" + this.hit]._xscale);
                        if(_root["char" + this.hit].heavy < 20)
                        {
                           if(this.heavy > 0)
                           {
                              _root["char" + this.hit].xSpeed += (this.hitFrames[charFrame][l][3] + 11) * _root.signOf(this._xscale);
                              _root["char" + this.hit].locomoteY(-10);
                           }
                           else
                           {
                              _root["char" + this.hit].xSpeed += this.hitFrames[charFrame][l][3] / 4 * _root.signOf(this._xscale);
                           }
                           if(Math.abs(this._x - _root["char" + this.hit]._x) < this.idealDistance)
                           {
                              _root["char" + this.hit].xSpeed += 5 * _root.signOf(_root["char" + this.hit]._x - this._x);
                              _root["char" + this.hit].locomoteX(12 * _root.signOf(_root["char" + this.hit]._x - this._x));
                           }
                        }
                        if(_root["char" + this.hit].invincibility > 0)
                        {
                           trace("Can\'t hit invincible");
                           _root.playSoundOnce("hit" + this.id,"block");
                           return undefined;
                        }
                        if(_root["char" + this.hit].heavy <= 0)
                        {
                           _root["char" + this.hit].hurtFrames = Math.ceil(this.hitFrames[charFrame][l][1] * (1 + Math.random()));
                        }
                        this.baseDamage = this.hitFrames[charFrame][l][2];
                        if((_root["char" + this.hit].charIn._currentframe == 21 || _root["char" + this.hit].charIn._currentframe == 23) && (this.charIn._currentframe == 20 || this.charIn._currentframe == 22))
                        {
                           this.baseDamage *= 1.4;
                        }
                        this.baseDamage = Math.ceil(this.baseDamage * (this.hitFrames[charFrame][l][5] / 100));
                        if(this.hitFrames[charFrame][l][5] > 20)
                        {
                           this.hitFrames[charFrame][l][5] -= 10 + this.baseDamage / 2;
                           _root.adjustFactors(this.id,this.baseDamage / 5);
                        }
                        if(this.rageMode <= 0)
                        {
                           if(_root["char" + this.hit].heavy < 20)
                           {
                              _root["char" + this.hit].ySpeed += this.hitFrames[charFrame][l][4] / 4;
                           }
                           _root["char" + this.hit].hp -= this.baseDamage;
                           this.dmgDealt += this.baseDamage;
                           _root["char" + this.hit].dmgTaken += this.baseDamage;
                           _root.createPart(16,_root["char" + this.hit]._x,_root["char" + this.hit]._y - _root.numBetween(_root["char" + this.hit]._height,50,80 * (1 + (_root["char" + this.hit].heavy > 0) * 0.4)) - 10,100,0,0,_root.pointValueParticle);
                           trace("pvp created at " + _root["part" + _root.recentPart]._x + "," + _root["part" + _root.recentPart]._y);
                           _root["part" + _root.recentPart]._rotation = 1;
                           _root["part" + _root.recentPart].pointValue = this.baseDamage;
                        }
                        else
                        {
                           if(_root["char" + this.hit].heavy < 20)
                           {
                              _root["char" + this.hit].ySpeed += this.hitFrames[charFrame][l][4] / 4 * 1.4;
                           }
                           this.baseDamage *= 1.6;
                           _root["char" + this.hit].hp -= Math.ceil(this.baseDamage);
                           _root["char" + this.hit].dmgTaken += Math.ceil(this.baseDamage);
                           this.dmgDealt += Math.ceil(this.baseDamage);
                           _root.createPart(16,_root["char" + this.hit]._x,_root["char" + this.hit]._y - _root.numBetween(_root["char" + this.hit]._height,50,80 * (1 + (_root["char" + this.hit].heavy > 0) * 0.4)) - 10,100,0,0,_root.pointValueParticle);
                           trace("pvp created at " + _root["part" + _root.recentPart]._x + "," + _root["part" + _root.recentPart]._y);
                           _root["part" + _root.recentPart]._rotation = 1;
                           _root["part" + _root.recentPart].pointValue = Math.ceil(this.baseDamage);
                        }
                        if(this.hitFrames[charFrame][l].length >= 7 && this.hitFrames[charFrame][l][6] != "")
                        {
                           _root.playSoundOnce("hit" + this.id,this.hitFrames[charFrame][l][6]);
                        }
                        else if(this.baseDamage <= 3 || this.hitFrames[charFrame][l][5] < 25)
                        {
                           _root.playSoundOnce("hit" + this.id,"hit1");
                        }
                        else if(this.baseDamage <= 12)
                        {
                           _root.playSoundOnce("hit" + this.id,"hit2");
                        }
                        else
                        {
                           _root.playSoundOnce("hit" + this.id,"hit3");
                        }
                        if(_root["char" + this.hit].hp <= 0)
                        {
                           this.kills++;
                        }
                        if(this.dSeg == -1)
                        {
                           if(this.curComboID == 0)
                           {
                              _root.createPart(18,_root["lb" + this.id]._x + _root["lb" + this.id]._xscale - 40,_root["lb" + this.id]._y + 10,100,0,0,_root.comboWaitParticle);
                              this.curComboID = _root.recentPart;
                              this.curComboAmt = 1;
                              this.curComboDMG = Math.round(this.baseDamage);
                              _root.setComboCounter(this.curComboID,1);
                              _root["part" + this.curComboID].airCombo = true;
                              _root["part" + this.curComboID].owner = this.id;
                           }
                           else
                           {
                              this.curComboAmt++;
                              this.curComboDMG += Math.round(this.baseDamage);
                              _root.setComboCounter(this.curComboID,this.curComboAmt);
                           }
                           if(this.id == 1)
                           {
                              if(this.curComboAmt > _root.preserveData.longCombo)
                              {
                                 _root.preserveData.longCombo = this.curComboAmt;
                              }
                              if(this.curComboDMG > _root.preserveData.damageCombo)
                              {
                                 _root.preserveData.damageCombo = this.curComboDMG;
                                 if(this.curComboDMG > 80 && !_root.preserveData.comboMedal && _root["char" + this.hit].AIcontrolled)
                                 {
                                    _root.preserveData.comboMedal = true;
                                    unlockMedal("C-C-Combo Maker");
                                 }
                              }
                           }
                        }
                        if(Math.abs(this.hitFrames[charFrame][l][4] / 4) > 2)
                        {
                           _root["char" + this.hit].goto(10,1,true);
                        }
                        else
                        {
                           _root["char" + this.hit].goto(8,1,true);
                        }
                        if(_root["char" + this.hit].dSeg != -1 || _root["char" + this.id].dSeg == -1)
                        {
                           this.threeQuartersX = (this.xSpeed - _root["char" + this.hit].xSpeed) * 0.9;
                           _root["char" + this.hit].xSpeed += this.threeQuartersX;
                           this.oneThirdX = (this._x + _root.signOf(this._xscale) * this.idealDistance - _root["char" + this.hit]._x) / 3;
                           _root["char" + this.hit].locomoteX(this.oneThirdX);
                           delete this.threeQuartersX;
                           delete this.oneThirdX;
                           if(this.dSeg <= 0)
                           {
                              if(this.ySpeed < _root["char" + this.hit].ySpeed)
                              {
                                 this.threeQuarters = (this.ySpeed - _root["char" + this.hit].ySpeed) * 0.9;
                                 _root["char" + this.hit].ySpeed += this.threeQuarters;
                                 delete this.threeQuarters;
                                 trace("float by attacker");
                              }
                              else
                              {
                                 this.threeQuarters = (_root["char" + this.hit].ySpeed - this.ySpeed) * 0.9;
                                 this.ySpeed += this.threeQuarters;
                                 delete this.threeQuarters;
                                 trace("float by victim");
                              }
                              if(this.ySpeed > -5)
                              {
                                 this.ySpeed -= 2;
                              }
                           }
                           if(_root["char" + this.hit].dSeg <= 0 && _root["char" + this.hit].ySpeed > -5)
                           {
                              _root["char" + this.hit].ySpeed -= 2;
                           }
                        }
                        else
                        {
                           _root["char" + this.hit].xSpeed += this.hitFrames[charFrame][l][3] / 2 * _root.signOf(this._xscale);
                        }
                        _root["char" + this.hit].registerDamage();
                        return undefined;
                     }
                     _root.playSoundOnce("hit" + this.id,"parry");
                     if(this.id == 1 || _root["char" + this.hit].id == 1)
                     {
                        _root.pauseFor += 6;
                     }
                     this.px = this._x + (this.idealDistance - 10 + random(20)) * _root.signOf(this._xscale);
                     this.py = this._y - 35 + random(20) - (this._y - _root["char" + this.hit]._y) / 2;
                     _root.createPart(39,this.px,this.py,- this._xscale,0,0,_root.playOnceParticle);
                     _root["char" + this.hit].hurtFrames = 0;
                     _root["char" + this.hit].parryCount++;
                     if(this.hit == 1 && _root["char" + this.hit].parryCount >= 3 && !_root.preserveData.parryMedal && this.AIcontrolled)
                     {
                        _root.preserveData.parryMedal = true;
                        unlockMedal("C-C-Combo Breaker");
                     }
                     if(_root["char" + this.hit]._currentframe == 11)
                     {
                        _root["char" + this.hit].goto(22,46,true);
                        if(_root["char" + this.hit].parryCount == 1)
                        {
                           _root["char" + this.hit].proPickup = 250;
                           _root["char" + this.hit].justBlocked = 6;
                        }
                        else if(_root["char" + this.hit].parryCount == 2)
                        {
                           _root["char" + this.hit].justBlocked = 6;
                           _root["char" + this.hit].setState(2);
                        }
                        else if(_root["char" + this.hit].parryCount == 3)
                        {
                           _root["char" + this.hit].justBlocked = 6;
                           _root["char" + this.hit].hp += 20;
                           _root["char" + this.hit].registerDamage();
                           _root["char" + this.hit].parryCount = 0;
                        }
                     }
                     else
                     {
                        this.xSpeed -= (this.hitFrames[charFrame][l][3] / 8 + 25) * _root.signOf(this._xscale);
                        this.ySpeed -= 4;
                        this.hurtFrames = 32;
                        this.goto(10,1,true);
                        _root["char" + this.hit]._xscale = Math.abs(_root["char" + this.hit]._xscale) * _root.signOf(this._x - _root["char" + this.hit]._x);
                        _root["char" + this.hit].lastLastA -= 5;
                        _root["char" + this.hit].justBlocked = 6;
                        _root["char" + this.hit].goto(22,_root["char" + this.hit].hitFrames[3][0],true);
                     }
                  }
                  break;
               }
            }
            this.hit++;
         }
      }
   }
}
maxZoom = 0;
maxX = 0;
maxY = 0;
lastCamPan = 0;
lastCamZoom = 0;
desiredX = 0;
desiredY = 0;
desiredScale = 100;
perfectX = 0;
perfectY = 0;
perfectScale = 0;
lastCamZoom = 0;
qualDelay = 0;
