function behave()
{
   if(!_root.paused)
   {
      this.cf = this.charIn._currentframe;
      if(this.charIn._currentframe != 9)
      {
         if(this.AIcontrolled)
         {
            this.behaveAI();
            this.cf = this.charIn._currentframe;
         }
         else
         {
            this.kd = _root.customKeyDown(this.id,6);
            this.ka = _root.customKeyDown(this.id,4);
            this.kw = _root.customKeyDown(this.id,7);
            this.ks = _root.customKeyDown(this.id,5);
            this.r = _root.customKeyDown(this.id,0);
            this.l = _root.customKeyDown(this.id,1);
            this.u = _root.customKeyDown(this.id,2);
            this.d = _root.customKeyDown(this.id,3);
            if(this.ks && this.freshS)
            {
               this.lastPressed = "ks";
            }
            if(this.kd && this.freshD)
            {
               this.lastPressed = "kd";
            }
            if(!this.ks)
            {
               this.freshS = true;
            }
            if(!this.kd)
            {
               this.freshD = true;
            }
         }
         if(this.ks)
         {
            this.mostRecentKS = 0;
         }
         else
         {
            this.mostRecentKS++;
         }
         if(this.kd)
         {
            this.mostRecentKD = 0;
         }
         else
         {
            this.mostRecentKD++;
         }
         if(this.ka && this.lastA == -1)
         {
            this.lastA = _root.matchDuration;
         }
         else if(!this.ka)
         {
            this.lastLastA = this.lastA;
            this.lastA = -1;
         }
         if(this.cullInput > 0)
         {
            if(this.dSeg > 0)
            {
               this.cullInput = 0;
               trace("Snaps out");
            }
            this.l = false;
            this.r = false;
            this.cullInput--;
         }
         if(this.cf == 4 || this.cf == 22 || this.cf == 23 || this.cf == 10 || this.cf == 25 && this.charIn.spriteIn._currentframe >= this.proJF && this.proJF > 0 || this.cf == 25 && this.charIn.spriteIn._currentframe >= this.proJD && this.proJD > 0)
         {
            if(this.l && this.xSpeed > -8 && this.cf != 10)
            {
               this.xSpeed--;
            }
            else if(this.r && this.xSpeed < 8 && this.cf != 10)
            {
               this.xSpeed++;
            }
            else
            {
               this.xSpeed /= 1.02;
            }
            if(this.ySpeed < -8 && !this.u || this.ySpeed <= - this.jumpSpeed)
            {
               this.ySpeed /= 1.08;
            }
            if(!this.locomoteX(this.xSpeed,false))
            {
               this.xSpeed *= -0.3;
            }
            this.locomoteY(this.ySpeed,false);
            if(this.charIn._currentframe == 8 || this.charIn._currentframe == 10)
            {
               this.ySpeed += 0.65;
               this.xSpeed /= 1.4;
            }
            else
            {
               this.ySpeed++;
            }
            if(this.ySpeed < 0)
            {
               if(this._y < -20)
               {
                  this.ySpeed /= 1.2;
               }
               else if(this._y < 50)
               {
                  this.ySpeed /= 1.1;
               }
            }
            if(this.heavy > 0 && this.ySpeed >= 0)
            {
               this.ySpeed += this.ySpeed / 5;
            }
         }
         else if(this.cf != 3 && !(this.cf == 25 && this.charIn.spriteIn._currentframe >= this.proJF && this.proJF > 0))
         {
            if(Math.abs(this.xSpeed) < 0.3)
            {
               this.xSpeed = 0;
            }
            else
            {
               this.locomoteX(this.xSpeed);
               this.xSpeed /= 1.35;
            }
            if(this.unobstructed(0,2,this.dSeg))
            {
               this.fGrnd = 1;
               while(this.fGrnd < 5)
               {
                  if(!_root["seg" + this.lastGroundSeg].hitTest(this._x,this._y + this.fGrnd,true) && _root["seg" + this.lastGroundSeg].hitTest(this._x,this._y + this.fGrnd + 1,true))
                  {
                     this._y += this.fGrnd;
                     break;
                  }
                  if(!_root["seg" + this.lastGroundSeg].hitTest(this._x,this._y - this.fGrnd,true) && _root["seg" + this.lastGroundSeg].hitTest(this._x,this._y - this.fGrnd + 1,true))
                  {
                     this._y -= this.fGrnd;
                     break;
                  }
                  this.fGrnd++;
               }
               if(this.fGrnd >= 5)
               {
                  if(this.r)
                  {
                     this.xSpeed = this.moveSpeed / 2.3;
                  }
                  else if(this.l)
                  {
                     this.xSpeed = (- this.moveSpeed) / 2.3;
                  }
                  if(this.destText == "seg" && _root["seg" + this.destID].enY > _root["seg" + this.lastGroundSeg].enY)
                  {
                     this.locomoteY(10);
                  }
                  this.goto(4,2,true);
                  this.cf = 4;
               }
            }
         }
      }
      if(this.cf == 9 || this.hp <= 0)
      {
         if(!this.unobstructed(0,2,this.dSeg))
         {
            this.charIn.gotoAndStop(9);
         }
      }
      else if(this.cf <= 2)
      {
         if(this.u)
         {
            if(this.r)
            {
               this.xSpeed = this.moveSpeed;
               this._xscale = Math.abs(this._xscale);
            }
            else if(this.l)
            {
               this.xSpeed = - this.moveSpeed;
               this._xscale = - Math.abs(this._xscale);
            }
            else
            {
               this.xSpeed = 0;
            }
            _root.createPart(38,this._x,this._y,100,0,0,_root.playOnceParticle);
            _root["part" + _root.recentPart]._rotation = this.xSpeed * 2;
            this.ySpeed = - this.jumpSpeed;
            this.goto(3,1,true);
            _root.playSoundOnce("launchLand","launching" + _root["seg" + this.dSeg].soundType);
            _root.playSoundOnce("launchLand2","jumpSound");
         }
         else if(this.d)
         {
            this.goto(7,1,true);
         }
         else if(this.ks)
         {
            if(this.freshS)
            {
               this.lastPressed = "";
               this.freshS = false;
               this.goto(20,1,true);
            }
         }
         else if(this.kd)
         {
            if(this.proPickup > 0)
            {
               if(this.charIn._currentframe != 25)
               {
                  this.goto(25,this.proSF,true);
               }
            }
            else if(this.maxhp > 60 && _root["lb" + this.id].pummelBar._currentframe - _root["lb" + this.id]._currentframe > _root["lb" + this.id]._totalframes / 5 && this.rageMode <= 0)
            {
               this.setState(2);
            }
            else if(this.freshD)
            {
               this.lastPressed = "";
               this.freshD = false;
               this.goto(21,1,true);
            }
         }
         else if(this.ka)
         {
            this.goto(5,1,true);
         }
         else if(this.r)
         {
            this.charIn.gotoAndStop(2);
            this.curPlaying = true;
            this._xscale = Math.abs(this._xscale);
            this.locomoteX(this.moveSpeed,false);
         }
         else if(this.l)
         {
            this.charIn.gotoAndStop(2);
            this.curPlaying = true;
            this._xscale = - Math.abs(this._xscale);
            this.locomoteX(- this.moveSpeed,false);
         }
         else if(this.charIn._currentframe != 25)
         {
            this.charIn.gotoAndStop(1);
            this.curPlaying = true;
         }
      }
      else if(this.cf == 4)
      {
         if(this.xSpeed > 0)
         {
            this._xscale = Math.abs(this._xscale);
         }
         else if(this.xSpeed < 0)
         {
            this._xscale = - Math.abs(this._xscale);
         }
         if(this.ks)
         {
            if(this.freshS)
            {
               this.lastPressed = "";
               this.freshS = false;
               if(this.r)
               {
                  this._xscale = Math.abs(this._xscale);
               }
               if(this.l)
               {
                  this._xscale = - Math.abs(this._xscale);
               }
               this.goto(22,1,true);
            }
         }
         else if(this.kd)
         {
            if(this.proPickup > 0 && this.proJF != 0)
            {
               this.goto(25,this.proJF,true);
            }
            else if(this.maxhp > 60 && _root["lb" + this.id].pummelBar._currentframe - _root["lb" + this.id]._currentframe > _root["lb" + this.id]._totalframes / 5 && this.rageMode <= 0)
            {
               this.setState(2);
            }
            else if(this.freshD)
            {
               this.lastPressed = "";
               this.freshD = false;
               if(this.r)
               {
                  this._xscale = Math.abs(this._xscale);
               }
               if(this.l)
               {
                  this._xscale = - Math.abs(this._xscale);
               }
               this.goto(23,1,true);
            }
         }
      }
      else if(this.cf >= 20)
      {
         if(this.cf != 25)
         {
            this.checkForHits(this.id,this.cf);
            if(this.lastPressed == "ks" && this.freshS && this.mostRecentKS <= 3)
            {
               this.chQuick = 0;
               while(this.chQuick < Math.floor(this.quickCombo[this.cf - 20].length / 3))
               {
                  if(Math.abs(this.quickCombo[this.cf - 20][this.chQuick * 3]) == this.charIn.spriteIn._currentframe && (this.lastStrikeHit || this.quickCombo[this.cf - 20][this.chQuick * 3] > 0))
                  {
                     this.lastPressed = "";
                     this.freshS = false;
                     this.goto(this.quickCombo[this.cf - 20][1 + this.chQuick * 3],this.quickCombo[this.cf - 20][2 + this.chQuick * 3],true);
                  }
                  this.chQuick++;
               }
            }
            else if(this.lastPressed == "kd" && this.freshD && this.mostRecentKD <= 3)
            {
               this.chFierce = 0;
               while(this.chFierce < Math.floor(this.fierceCombo[this.cf - 20].length / 3))
               {
                  if(Math.abs(this.fierceCombo[this.cf - 20][this.chFierce * 3]) == this.charIn.spriteIn._currentframe && (this.lastStrikeHit || this.fierceCombo[this.cf - 20][this.chFierce * 3] > 0))
                  {
                     this.lastPressed = "";
                     this.freshD = false;
                     this.goto(this.fierceCombo[this.cf - 20][1 + this.chFierce * 3],this.fierceCombo[this.cf - 20][2 + this.chFierce * 3],true);
                  }
                  this.chFierce++;
               }
            }
         }
         else
         {
            if(this.charIn._currentframe != 25)
            {
               this.findProjectileFrame();
            }
            if(this._currentframe <= 2)
            {
               this.proPickup -= 1;
               if(_root.ir(this.charIn.spriteIn._currentframe,this.proSF,this.proSF + 3))
               {
                  _root.createPro(this._currentframe,this._x + this._xscale,this._y - 24,this._xscale,this._xscale * (1 + (Math.random() - 0.5)),random(3) - 1);
               }
               else if(_root.ir(this.charIn.spriteIn._currentframe,this.proSU,this.proSU + 3))
               {
                  _root.createPro(this._currentframe,this._x,this._y - 60,100,(1 + Math.random()) * _root.signOf(this._xscale),-75 - random(50));
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(_root.ir(this.charIn.spriteIn._currentframe,this.proJF,this.proJF + 3))
               {
                  _root.createPro(this._currentframe,this._x + this._xscale,this._y - 24,this._xscale,this._xscale * (1 + (Math.random() - 0.5)),random(3) - 1);
               }
               else if(_root.ir(this.charIn.spriteIn._currentframe,this.proJD,this.proJD + 3))
               {
                  _root.createPro(this._currentframe,this._x,this._y + 10,100,(1 + Math.random()) * _root.signOf(this._xscale),75 + random(50));
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(_root.ir(this.charIn.spriteIn._currentframe,this.proJU,this.proJU + 3))
               {
                  _root.createPro(this._currentframe,this._x,this._y - 60,100,(1 + Math.random()) * _root.signOf(this._xscale),-75 - random(50));
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
            }
            else if(this._currentframe == 3)
            {
               if(this.charIn.spriteIn._currentframe == 2)
               {
                  this.proPickup -= 4;
                  _root.createPro(7,this._x + this._xscale / 3,this._y - 42,this._xscale,this._xscale / 3,-1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(this.charIn.spriteIn._currentframe == 10)
               {
                  this.proPickup -= 4;
                  _root.createPro(7,this._x + this._xscale / 3,this._y - 50,this._xscale,this._xscale / 3,-1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
            }
            else if(this._currentframe == 4)
            {
               if(this.charIn.spriteIn._currentframe == 8)
               {
                  this.proPickup -= 3;
                  _root.createPro(5,this._x + this._xscale / 3,this._y - 30,this._xscale,this._xscale / 3,-1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(this.charIn.spriteIn._currentframe == 21)
               {
                  this.proPickup -= 3;
                  _root.createPro(5,this._x + this._xscale / 3,this._y - 47,this._xscale,this._xscale / 3,-1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
            }
            else if(this._currentframe == 5)
            {
               if(this.charIn.spriteIn._currentframe == 14)
               {
                  _root.createPart(33,this._x + this._xscale / 2,this._y - 50,this._xscale / 4,0,0,_root.playOnceParticle);
                  _root.createPro(8,this._x + this._xscale / 2,this._y - 50,this._xscale,this._xscale,-1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(this.charIn.spriteIn._currentframe == 36)
               {
                  _root.createPart(33,this._x + this._xscale / 2,this._y - 52,this._xscale / 4,0,0,_root.playOnceParticle);
                  _root.createPro(8,this._x + this._xscale / 2,this._y - 52,this._xscale,this._xscale,-1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
            }
            else if(this._currentframe == 6)
            {
               if(this.charIn.spriteIn._currentframe >= 7 && this.charIn.spriteIn._currentframe % 3 == 0)
               {
                  this.proPickup -= 2;
                  this.scrib = 1;
                  while(this.scrib <= _root.numChars)
                  {
                     if(this.scrib != this.id && Math.abs(this._x + this._xscale / 2 - _root["char" + this.scrib]._x) < 100 && Math.abs(this._y - 50 - (_root["char" + this.scrib]._y - 30)) < 60)
                     {
                        _root.takeHit(this.scrib,3,this._xscale / 40,-3,2);
                     }
                     this.scrib++;
                  }
                  delete this.scrib;
               }
            }
            else if(this._currentframe == 7)
            {
               if(this.charIn.spriteIn._currentframe == 21)
               {
                  _root.createPart(33,this._x + this._xscale / 2,this._y - 43,this._xscale,0,0,_root.playOnceParticle);
                  this.multib = 1;
                  while(this.multib <= 6)
                  {
                     _root.createPro(9,this._x + this._xscale / 3,this._y - 43,this._xscale,this._xscale / 2.3,random(8) + 1 - random(2) * 9);
                     _root["pro" + (_root.proIter - 1)].owner = this.id;
                     if(this._xscale < 0)
                     {
                        _root["pro" + (_root.proIter - 1)]._rotation = 180 - _root["pro" + (_root.proIter - 1)]._rotation;
                     }
                     this.multib++;
                  }
               }
            }
            else if(this._currentframe == 8)
            {
               this.proPickup = 0;
               if(this.l)
               {
                  this._xscale = - Math.abs(this._xscale);
               }
               else if(this.r)
               {
                  this._xscale = Math.abs(this._xscale);
               }
               if(!this.locomoteX(this._xscale / 10))
               {
                  this._xscale *= -1;
               }
               if(this.charIn.spriteIn._currentframe == 2)
               {
                  _root.playSoundOnce("char" + this.id,"spawnSound");
               }
               else if(this.charIn.spriteIn._currentframe >= 3 && this.charIn.spriteIn._currentframe % 5 == 0)
               {
                  this.scrib = 1;
                  while(this.scrib <= _root.numChars)
                  {
                     if(this.scrib != this.id && _root["char" + this.scrib].hurtFrames <= 0 && this.hitTest(_root["char" + this.scrib]._x,_root["char" + this.scrib]._y - 30,true))
                     {
                        if(!_root.preserveData.numPlayers >= 2)
                        {
                           _root.pauseFor = 4;
                        }
                        _root.takeHit(this.scrib,8,25,-15,10);
                        _root.playSoundOnce("char" + this.id,"hit2");
                        _root.createPart(23,_root["char" + this.scrib]._x,_root["char" + this.scrib]._y,this._xscale,this._xscale / 10,0,_root.playOnceParticle);
                     }
                     this.scrib++;
                  }
                  delete this.scrib;
               }
            }
            else if(this._currentframe == 9)
            {
               if(this.charIn.spriteIn._currentframe == 2)
               {
                  _root.createPart(32,this._x + this._xscale / 3,this._y - 20,this._xscale / 4,0,0,_root.playOnceParticle);
                  _root.createPro(6,this._x + this._xscale / 4,this._y - 20,100,this._xscale / 4,1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(this.charIn.spriteIn._currentframe == 9)
               {
                  _root.createPart(32,this._x,this._y - 20,25,0,0,_root.playOnceParticle);
                  _root["part" + _root.recentPart]._rotation -= 90;
                  _root.createPro(6,this._x - this._xscale / 7,this._y - 40,100,1,-20);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(this.charIn.spriteIn._currentframe == 14)
               {
                  _root.createPart(32,this._x + this._xscale / 3,this._y - 20,this._xscale / 4,0,0,_root.playOnceParticle);
                  _root.createPro(6,this._x + this._xscale / 4,this._y - 50,100,this._xscale / 4,1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
               else if(this.charIn.spriteIn._currentframe == 20)
               {
                  _root.createPart(32,this._x,this._y - 20,25,0,0,_root.playOnceParticle);
                  _root["part" + _root.recentPart]._rotation += 90;
                  _root.createPro(6,this._x,this._y,100,1,20);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
               }
            }
            else if(this._currentframe == 11 || this._currentframe == 12)
            {
               this.proPickup -= 1;
               if(this.charIn.spriteIn._currentframe == 2)
               {
                  _root.createPro(11,this._x + this._xscale,this._y - 24,this._xscale,this._xscale * (1 + (Math.random() - 0.5)),random(3) - 1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
                  _root.playSoundOnce("bullet","bulletSound");
               }
               else if(this.charIn.spriteIn._currentframe == 10)
               {
                  _root.createPro(10,this._x,this._y - 40,100,this._xscale * (1 + (Math.random() - 0.5)),1);
                  _root["pro" + (_root.proIter - 1)].owner = this.id;
                  _root.playSoundOnce("bullet","bulletSound");
               }
            }
            else if(this._currentframe == 13)
            {
               this.proPickup -= 1;
               if(this.charIn.spriteIn._currentframe == 14)
               {
                  _root.createPart(42,this._x + 28 * (this._xscale / 100),this._y - 39,this._xscale,0,0,_root.lobbedSpiderParticle);
                  _root["part" + _root.recentPart].owner = this.id;
                  _root["part" + _root.recentPart]._rotation = 0;
                  _root["part" + _root.recentPart].forcedXS = 6 * (this._xscale / 100);
                  _root["part" + _root.recentPart].forcedYS = -8;
               }
            }
         }
      }
      else if(this.cf == 7)
      {
         if(this.ks)
         {
            this.lastPressed = "";
            this.freshS = false;
            this.goto(24,this.cqStart,true);
         }
         else if(this.kd)
         {
            this.lastPressed = "";
            this.freshD = false;
            this.goto(24,this.cfStart,true);
         }
         else if(this.ka)
         {
            this.goto(5,1,true);
         }
         else if(!this.d)
         {
            this.goto(1,1,true);
         }
      }
      else if(this.cf == 8 || this.cf == 10)
      {
         this.hurtFrames--;
         if(this.hurtFrames <= 0)
         {
            this.goto(1,1,true);
         }
      }
      else if(this.cf == 5)
      {
         if(!this.ka)
         {
            this.goto(7,1,false);
         }
      }
      if(this.frameActions[this.charIn._currentframe] != 0)
      {
         this.chFrAct = 0;
         while(this.chFrAct < Math.floor(this.frameActions[this.charIn._currentframe].length / 4))
         {
            if(this.charIn.spriteIn._currentframe == this.frameActions[this.charIn._currentframe][0 + this.chFrAct * 4])
            {
               if(this.frameActions[this.charIn._currentframe][1 + this.chFrAct * 4] == 0)
               {
                  this.charIn.spriteIn.stop();
                  this.curPlaying = false;
               }
               else if(this.frameActions[this.charIn._currentframe][1 + this.chFrAct * 4] > 0)
               {
                  this.goto(this.frameActions[this.charIn._currentframe][1 + this.chFrAct * 4],this.frameActions[this.charIn._currentframe][2 + this.chFrAct * 4],this.frameActions[this.charIn._currentframe][3 + this.chFrAct * 4]);
               }
               else if(this.frameActions[this.charIn._currentframe][1 + this.chFrAct * 4] < 0)
               {
                  this.frmAct(this.frameActions[this.charIn._currentframe][1 + this.chFrAct * 4],this.frameActions[this.charIn._currentframe][2 + this.chFrAct * 4],this.frameActions[this.charIn._currentframe][3 + this.chFrAct * 4]);
               }
            }
            this.chFrAct++;
         }
      }
      if(this.dSeg != -1 && this.dSeg != undefined)
      {
         this.parryCount = 0;
         if(this.curComboID > 0 && _root["part" + this.curComboID].airCombo)
         {
            _root["part" + this.curComboID].behave = _root.comboCounterParticle;
            this.curComboID = 0;
         }
         this.curComboID = 0;
         this.lastGroundSeg = this.dSeg;
         this.segBehave = _root["seg" + this.dSeg].behave;
      }
      else
      {
         delete this.segBehave;
      }
      this.segBehave();
      if(Math.abs(this.charIn._x - this.ciBirthX) < 0.01 || this.charIn._currentframe != 5)
      {
         this.charIn._x = this.ciBirthX;
      }
      else
      {
         this.charIn._x = this.ciBirthX + (this.ciBirthX - this.charIn._x) * 0.3;
      }
      if(this.hp > 0)
      {
         this.survivalTime = _root.matchDuration;
      }
      if(this.proPickup > 0)
      {
         this.proPickup--;
      }
      if(this.rageMode > 0)
      {
         this.rageMode--;
         if(this.rageMode <= 0)
         {
            this.setState(1);
         }
         else if(this.rageMode <= 40)
         {
            this.charIn.col.setTransform({rb:Math.ceil(4.5 * this.rageMode),gb:0,bb:0});
         }
      }
      if(this.invincibility > 0)
      {
         this.invincibility--;
         if(this.invincibility <= 0)
         {
            this.setState(1);
         }
         else if(this.invincibility <= 40)
         {
            this.charIn.col.setTransform({rb:Math.ceil(4.25 * this.invincibility),gb:Math.ceil(3.125 * this.invincibility),bb:0});
         }
      }
      if(this.landMine > 0)
      {
         this.landMine--;
         if((this.landMine - 1) % 60 == 0)
         {
            _root.createPart(1,this._x,this._y,100,0,-10,_root.landMineParticle);
            _root["part" + _root.recentPart]._rotation = 0;
            _root["part" + _root.recentPart].owner = this.id;
         }
      }
      if(this.regen > 0)
      {
         this.regen--;
         if(this.regen <= 0)
         {
            this.setState(1);
         }
         else if(this.regen <= 40)
         {
            this.charIn.col.setTransform({rb:0,gb:Math.ceil(4 * this.regen),bb:0});
         }
         else if(this.hp > 0 && (this.hp > this.maxhp / 1.7 && this.regen % 5 == 0 || this.hp < this.maxhp / 1.7 && this.regen % 3 == 0))
         {
            this.hp++;
            this.registerDamage();
         }
      }
      if(this.heavy > 0)
      {
         this.heavy--;
         if(this.heavy <= 0)
         {
            this.setState(1);
         }
         else if(this.heavy >= 230)
         {
            this.charIn.col.setTransform({rb:(this.heavy - 230) * 5,gb:(this.heavy - 230) * 5,bb:(this.heavy - 230) * 5});
         }
         else if(this.heavy <= 25 && this.heavy > 20)
         {
            this._xscale = _root.signOf(this._xscale) * this.nativeXScale * 1.8 + _root.signOf(this._xscale) * Math.pow(25 - this.heavy,2);
            this._yscale = this.nativeYScale * 1.8 + Math.pow(25 - this.heavy,2);
         }
         else if(this.heavy <= 20)
         {
            this._xscale = _root.signOf(this._xscale) * this.nativeXScale + _root.signOf(this._xscale) * this.heavy * 2.5;
            this._yscale = Math.abs(this._xscale) - 5;
         }
      }
      if(this.justBlocked > 0 && this.transformTime == undefined)
      {
         this.justBlocked--;
         this.col.setTransform({rb:0,gb:0,bb:this.justBlocked * 35});
      }
      if(this.lifeline > 0)
      {
         this.lifeline--;
         if(this.lifeline <= 0)
         {
            _root.createPart(6,this._x,this._y - 40,100,0,0,_root.playOnceParticle);
            this.removeMovieClip();
         }
      }
      if(this.transformTime != undefined && this.hp > 0)
      {
         this.transformTime--;
         if(this.transformTime <= 0)
         {
            _root.createPart(28,this._x,this._y - 40,100,0,0,_root.followPlayOnceParticle);
            _root["part" + _root.recentPart].owner = this.id;
            _root.playSoundOnce("char" + this.id,"transformSound");
            if(this._currentframe == 10)
            {
               this.newForm = 10;
               while(this.newForm == 10)
               {
                  this.newForm = random(13) + 1;
               }
               _root.loadCharacter(this.newForm,this.id,!this.AIcontrolled);
               delete this.newForm;
            }
            else
            {
               _root.loadCharacter(10,this.id,!this.AIcontrolled);
            }
         }
      }
      if(this.sinceLastHit < 100)
      {
         this.sinceLastHit++;
      }
      if(_root["lb" + this.id]._currentframe < _root["lb" + this.id].pummelBar._currentframe)
      {
         if(this.sinceLastHit >= 30)
         {
            _root["lb" + this.id].pummelBar.prevFrame();
         }
      }
      else if(_root["lb" + this.id]._currentframe > _root["lb" + this.id].pummelBar._currentframe)
      {
         _root["lb" + this.id].pummelBar.gotoAndStop(_root["lb" + this.id]._currentframe);
      }
      if(_root["bs" + this.id]._currentframe > this.blockStamina / 10 || _root["bs" + this.id]._currentframe >= 31)
      {
         _root["bs" + this.id].stop();
      }
      if(this.blockStamina < 300)
      {
         this.blockStamina++;
      }
      if(blockStamina % 10 == 0)
      {
         _root["bs" + this.id].gotoAndStop(Math.ceil(this.blockStamina / 10) + 1);
      }
      if(this._y > 700)
      {
         if(this.hp > 30)
         {
            this.hp -= 30;
         }
         else
         {
            this.hp = 1;
         }
         this.pitfalls++;
         if(this.pitfalls >= 3 && this.team != _root.char1.team && _root.preserveData.playMode != 4 && !_root.preserveData.wileMedal && this.AIcontrolled)
         {
            _root.preserveData.wileMedal = true;
            unlockMedal("Wile E. Ways");
         }
         this.registerDamage();
         this.goToSpawn = _root.getMostRemoteSpawn(this.team);
         this._x = _root.spawnPoints[this.goToSpawn][0];
         this._y = _root.spawnPoints[this.goToSpawn][1];
         this.cullInput = 30;
         _root.playSoundOnce("char" + this.id,"spawnSound");
         _root.createPart(5,this._x,this._y - 20 + random(10),100,0,-2,_root.floatParticle);
         _root.createPart(5,this._x,this._y - 20 + random(10),100,3,-2,_root.floatParticle);
         _root.createPart(5,this._x,this._y - 20 + random(10),100,-3,-2,_root.floatParticle);
         _root.createPart(5,this._x,this._y - 20 + random(10),100,2,-2,_root.floatParticle);
         _root.createPart(5,this._x,this._y - 20 + random(10),100,-2,-2,_root.floatParticle);
         _root.createPart(5,this._x - 5 + random(10),this._y - 32,100,2.5,-1,_root.floatParticle);
         _root.createPart(5,this._x - 5 + random(10),this._y - 32,100,-2.5,-1,_root.floatParticle);
         _root.createPart(5,this._x - 5 + random(10),this._y - 32,100,2.5,-1,_root.floatParticle);
         _root.createPart(5,this._x - 5 + random(10),this._y - 32,100,-2.5,-1,_root.floatParticle);
         this.xSpeed = 0;
         this.ySpeed = -5;
      }
   }
}
function findProjectileFrame()
{
   if(this.unobstructed(0,2,this.dSeg))
   {
      if(this.u && this.proJU != 0)
      {
         this.goto(25,this.proJU,true);
      }
      else if(this.d && this.proJD != 0)
      {
         this.goto(25,this.proJD,true);
      }
      else if(this.proJF != 0)
      {
         this.goto(25,this.proJF,true);
      }
      else
      {
         this.goto(23,1,true);
      }
   }
   else if(!this.unobstructed(0,2,this.dSeg))
   {
      if(this.u && this.proSU != 0)
      {
         this.goto(25,this.proSU,true);
      }
      else if(!this.u || this.proSU == 0)
      {
         this.goto(25,this.proSF,true);
      }
   }
}
function customKeyDown(charID, actionID)
{
   if(_root.preserveData.numPlayers > 1)
   {
      charID = charID + 1;
   }
   keyID = _root.preserveData.customKeys[charID][actionID];
   if(keyID >= 0)
   {
      return Key.isDown(keyID) || keyID >= 97 && keyID <= 122 && Key.isDown(keyID - 32);
   }
   if(keyID == -1 && Key.isDown(37))
   {
      return true;
   }
   if(keyID == -2 && Key.isDown(39))
   {
      return true;
   }
   if(keyID == -3 && Key.isDown(38))
   {
      return true;
   }
   if(keyID == -4 && Key.isDown(40))
   {
      return true;
   }
   if(keyID == -5 && Key.isDown(16))
   {
      return true;
   }
   if(keyID == -6 && Key.isDown(17))
   {
      return true;
   }
   if(keyID == -7 && Key.isDown(18))
   {
      return true;
   }
   if(keyID == -8 && Key.isDown(20))
   {
      return true;
   }
   if(keyID == -9 && Key.isDown(9))
   {
      return true;
   }
   if(keyID == -10 && Key.isDown(46))
   {
      return true;
   }
   if(keyID == -11 && Key.isDown(45))
   {
      return true;
   }
   if(keyID == -12 && Key.isDown(36))
   {
      return true;
   }
   if(keyID == -13 && Key.isDown(35))
   {
      return true;
   }
   if(keyID == -14 && Key.isDown(34))
   {
      return true;
   }
   if(keyID == -15 && Key.isDown(33))
   {
      return true;
   }
   return false;
}
function hitPro(sx, sy, stype)
{
   this.hChar = 1;
   while(this.hChar <= _root.numChars)
   {
      if(_root["char" + this.hChar].hp > 0 && _root["char" + this.hChar].hitTest(sx,sy,true))
      {
         return this.hChar;
      }
      this.hChar++;
   }
   return 99;
}
function registerDamage()
{
   if(this.hp > this.maxhp)
   {
      this.hp = this.maxhp;
   }
   if(this.hp <= 0 && this.charIn._currentframe != 9 && !this.unobstructed(0,2,this.dSeg))
   {
      _root.pauseFor = 20;
      this.goto(9,1,true);
      this.setState(0);
      _root["lb" + this.id].gotoAndStop(1);
   }
   else if(this.hp > 0)
   {
      _root["lb" + this.id].gotoAndStop(Math.floor(200 * (this.hp / this.maxhp)) + 1);
   }
   else
   {
      _root["lb" + this.id].gotoAndStop(1);
   }
   _root["lb" + this.id].head.gotoAndStop(this._currentframe);
}
function takeHit(thid, thdmg, frcX, frcY, frms)
{
   if(_root["char" + thid].invincibility > 0 || _root["char" + thid].hp <= 0)
   {
      trace("bails because of invincibility or death");
      return undefined;
   }
   this.sinceLastHit = 0;
   if(_root["char" + thid].hurtFrames < frms)
   {
      _root["char" + thid].hurtFrames = frms;
   }
   _root["char" + thid].hp -= thdmg;
   _root["char" + thid].dmgTaken += thdmg;
   if(thdmg > 0)
   {
      _root.createPart(16,_root["char" + thid]._x,_root["char" + thid]._y - _root.numBetween(_root["char" + thid]._height,50,80 * (1 + (_root["char" + thid].heavy > 0) * 0.4)) - 10,100,0,0,_root.pointValueParticle);
      trace("pvp created at " + _root["part" + _root.recentPart]._x + "," + _root["part" + _root.recentPart]._y);
      _root["part" + _root.recentPart]._rotation = 1;
      _root["part" + _root.recentPart].pointValue = thdmg;
   }
   else
   {
      trace("thdmg <0 =" + thdmg);
   }
   _root["char" + thid].xSpeed += frcX;
   _root["char" + thid].ySpeed += frcY;
   if(_root["char" + thid].hurtFrames >= 1)
   {
      if(frcY < -2)
      {
         _root["char" + thid].goto(10,1,true);
      }
      else
      {
         _root["char" + thid].goto(8,1,true);
      }
   }
   _root["char" + thid].registerDamage();
   return undefined;
}
function locomoteX(inc, forced)
{
   if(this._currentframe == 6)
   {
      if(this.charIn._currentframe == 2 && (this.charIn.spriteIn._currentframe > 23 && this.charIn.spriteIn._currentframe < 30 || this.charIn.spriteIn._currentframe < 7))
      {
         return undefined;
      }
   }
   if(!forced)
   {
      if(this.dSeg == -1 && this.unobstructed(inc,0,true) && this.ySpeed < -2)
      {
         this._x += inc;
         return true;
      }
      this.ilocox = Math.abs(Math.ceil(inc));
      while(this.ilocox >= - Math.abs(Math.ceil(inc)))
      {
         if(this.unobstructed(inc,this.ilocox,true) && (!this.unobstructed(inc,this.ilocox + 2) || this.ilocox <= 0))
         {
            this._x += inc;
            this._y += this.ilocox;
            if(_root.highMechanics)
            {
               if(!this.unobstructed(0,2,0) && this.ySpeed > 0 && (this.charIn._currentframe == 4 || this.charIn._currentframe == 22 || this.charIn._currentframe == 23))
               {
                  this.xSpeed /= 3.5;
                  this.goto(1,1,true);
                  this.ySpeed = 0;
               }
            }
            return true;
         }
         this.ilocox -= 2;
      }
   }
   return false;
}
function locomoteY(inc, forced)
{
   if(this.unobstructed(0,inc,this.dSeg))
   {
      this._y += inc;
      return true;
   }
   if(inc < 0)
   {
      this.ySpeed = Math.abs(this.ySpeed / 2);
   }
   else
   {
      this.ilocoy = Math.ceil(inc);
      while(this.ilocoy >= 0)
      {
         if(this.unobstructed(0,this.ilocoy,this.dSeg))
         {
            this._y += this.ilocoy;
            if(this.ySpeed > 16)
            {
               _root.createPart(26,this._x,this._y,40,2,0,_root.playOnceParticle);
               _root.createPart(26,this._x,this._y,-40,-2,0,_root.playOnceParticle);
               this.xSpeed /= 2.5;
               this.goto(6,1,true);
               if(this.heavy > 20)
               {
                  _root.playSoundOnce("heavyStomp","heavyStomp");
                  _root.screenShake += 10;
                  this.launchChars = 0;
                  while(this.launchChars <= _root.numChars)
                  {
                     if(_root["char" + this.launchChars].hp > 0 && _root["char" + this.launchChars].dSeg > 0 && this.launchChars != this.id && _root["char" + this.launchChars].heavy < 20)
                     {
                        _root["char" + this.launchChars].ySpeed = (- this.ySpeed) / 2;
                        _root["char" + this.launchChars].locomoteY(-15);
                     }
                     this.launchChars++;
                  }
               }
               else
               {
                  _root.playSoundOnce("launchLand","landing" + _root["seg" + this.dSeg].soundType);
               }
            }
            else
            {
               this.xSpeed /= 3.5;
               this.goto(1,1,true);
               _root.playSoundOnce("launchLand","landing" + _root["seg" + this.dSeg].soundType);
            }
            this.ySpeed = 0;
            return true;
         }
         this.ilocoy -= 2;
      }
   }
   return false;
}
function unobstructed(incX, incY, dependSeg)
{
   this.cf2 = this.charIn._currentframe;
   this.unobs = 1;
   while(this.unobs <= _root.numSegs)
   {
      if(_root["seg" + this.unobs].hitTest(this._x + incX,this._y + incY,true) && (!_root["seg" + this.unobs].hitTest(this._x,this._y,true) || this.unobs == 1))
      {
         if(this.ySpeed >= -2)
         {
            if(!_root["seg" + this.dSeg].hitTest(this._x,this._y + 3,true))
            {
               this.dSeg = this.unobs;
            }
            return false;
         }
         if(this.unobs == 1)
         {
            return false;
         }
      }
      this.unobs++;
   }
   this.dSeg = -1;
   return true;
}
function setState(stateID)
{
   if(this.lockState && this.stateID != 4)
   {
      return undefined;
   }
   if(this.stateID > 1)
   {
      this.setState(1);
   }
   if(stateID == 0)
   {
      this.setState(1);
      this.orbiter = 0;
      this.landMine = 0;
   }
   else if(stateID == 1)
   {
      if(this.rageMode > 0)
      {
         this.rageMode = 0;
         this.rage.gotoAndStop(3);
         this.charIn.col.setTransform({rb:0,gb:0,bb:0});
      }
      if(this.invicibility > 0)
      {
         this.invincibility = 0;
         this.rage.gotoAndStop(3);
         this.charIn.col.setTransform({rb:0,gb:0,bb:0});
      }
      if(this.regeneration > 0)
      {
         this.regeneration = 0;
         this.rage.gotoAndStop(3);
         this.charIn.col.setTransform({rb:0,gb:0,bb:0});
      }
   }
   else if(stateID == 2)
   {
      this.rageMode = 250;
      this.rage.gotoAndStop(2);
      this.charIn.col.setTransform({rb:180,gb:0,bb:0});
   }
   else if(stateID == 3)
   {
      this.invincibility = 250;
      this.charIn.col.setTransform({rb:170,gb:125,bb:10});
      this.rage.gotoAndStop(4);
   }
   else if(stateID == 4)
   {
      this.orbiter = 500;
      _root.createPart(2,this._x,this._y - 40,100,0,0,_root.orbiterParticle);
      _root["part" + _root.recentPart]._rotation -= 120;
      _root["part" + _root.recentPart].owner = this.id;
      _root.createPart(2,this._x,this._y - 40,100,0,0,_root.orbiterParticle);
      _root["part" + _root.recentPart]._rotation += 120;
      _root["part" + _root.recentPart].owner = this.id;
      _root.createPart(2,this._x,this._y - 40,100,0,0,_root.orbiterParticle);
      _root["part" + _root.recentPart].owner = this.id;
   }
   else if(stateID == 5)
   {
      this.regen = 250;
      this.charIn.col.setTransform({rb:0,gb:160,bb:0});
      this.rage.gotoAndStop(6);
   }
   else if(stateID == 6)
   {
      this.heavy = 250;
      this._xscale = _root.signOf(this._xscale) * this.nativeXScale * 1.8;
      this._yscale = this.nativeYScale * 1.8;
      _root.createPart(5,this._x + 14,this._y - 46,100,2,-5,_root.playOnceParticle);
      _root.createPart(5,this._x - 12,this._y - 46,100,-2,-5,_root.playOnceParticle);
      _root.createPart(5,this._x + 14,this._y - 46,100,2,5,_root.playOnceParticle);
      _root.createPart(5,this._x - 12,this._y - 46,100,-2,5,_root.playOnceParticle);
      _root.createPart(5,this._x + 18,this._y - 46,100,6,0,_root.playOnceParticle);
      _root.createPart(5,this._x - 16,this._y - 46,100,-6,0,_root.playOnceParticle);
   }
}
function goto(f1, f2, autop)
{
   this.lastStrikeHit = false;
   if(this.charIn._currentframe == 9)
   {
      return undefined;
   }
   if(this.hurtFrames <= 0)
   {
      this.curPlaying = autop;
      this.charIn.gotoAndStop(f1);
      if(f2 > this.charIn.spriteIn._totalframes)
      {
         this.charIn.spriteIn.gotoAndStop(this.charIn.spriteIn._totalframes);
      }
      else
      {
         this.charIn.spriteIn.gotoAndStop(f2);
      }
      if(autop)
      {
         this.charIn.spriteIn.play();
      }
   }
   else if((this.unobstructed(0,2,this.dSeg) || this.ySpeed < 0) && this.charIn._currentframe != 10)
   {
      this.curPlaying = true;
      this.charIn.gotoAndStop(10);
      this.charIn.spriteIn.gotoAndPlay(1);
   }
   else if(this.charIn._currentframe != 8)
   {
      this.curPlaying = true;
      this.charIn.gotoAndStop(8);
      this.charIn.spriteIn.gotoAndPlay(1);
   }
   this.cf = this.charIn._currentframe;
}
function checkForHits(charID, charFrame)
{
   this.checkForHits = _root.checkForHits2;
}
function frmAct(id, param1, param2)
{
   if(id == -5)
   {
      this.xSpeed += param1 * _root.signOf(this._xscale);
   }
   else if(id == -6)
   {
      this.ySpeed += param1;
   }
   else if(id == -7)
   {
      if(!param2)
      {
         this.xSpeed = Math.abs(this._xscale) / this._xscale * param1;
      }
      else
      {
         this.xSpeed = param1;
      }
   }
   else if(id == -8)
   {
      this.ySpeed = param1;
   }
   else if(id == -9)
   {
      this.locomoteX(param1);
   }
   else if(id == -10)
   {
      this.locomoteY(param1);
   }
   else if(id == -11)
   {
      if(this.curPlaying)
      {
         this.stop();
         this.curPlaying = false;
         this.cats = 1;
         while(this.cats <= _root.teams.length + 1)
         {
            if(_root.checkForWin(this.cats))
            {
               _root.win(this.cats);
            }
            this.cats++;
         }
      }
   }
   else if(id == -12)
   {
      if(!this.kd || this.proPickup <= 0)
      {
         this.goto(4,1,true);
      }
      else
      {
         this.findProjectileFrame();
      }
   }
   else if(id == -13)
   {
      if(!this.kd || this.proPickup <= 0)
      {
         this.goto(1,1,true);
      }
      else
      {
         this.findProjectileFrame();
      }
   }
   else if(id == -14)
   {
      _root.createPart(25,this._x + (Math.floor(param1 / 10) * 10 + 6) * (this._xscale / 100),this._y - param1 % 10 * 10 * (Math.abs(this._xscale) / 100) - 8,40,0,0,_root.playOnceParticle);
   }
   else if(id == -15)
   {
      _root.playSoundOnce("char" + this.id,_root.soundArray[param1]);
   }
}
function behaveAI()
{
   this.behaveAI = _root.behaveAI2;
}
function updateDest()
{
   this.sep = this._x - (_root.segPoints[this.destID][0] + _root.segPoints[this.destID][2]) / 2;
   this.lift = this._y - (_root.segPoints[this.destID][1] + _root.segPoints[this.destID][3]) / 2;
   this.wid = Math.abs(_root.segPoints[this.destID][0] - _root.segPoints[this.destID][2]);
}
function chooseNextSeg()
{
   if(this.dSeg == -1)
   {
      return undefined;
   }
   if(this.ultDestText == "seg")
   {
      if(!_root.member(this.destID,_root.paths[this.dSeg][this.ultDestID]))
      {
         if(_root.paths[this.dSeg][this.ultDestID].length > 0)
         {
            this.destID = _root.paths[this.dSeg][this.ultDestID][random(_root.paths[this.dSeg][this.ultDestID].length)];
         }
         else
         {
            this.destID = _root.paths[this.dSeg][this.ultDestID];
         }
      }
   }
   else if(this.ultDestText == "char" && this.dSeg != -1 && _root["char" + this.ultDestID].dSeg != -1)
   {
      if(!_root.member(this.destID,_root.paths[this.dSeg][_root["char" + this.ultDestID].dSeg]))
      {
         if(_root.paths[this.dSeg][_root["char" + this.ultDestID].dSeg].length > 0)
         {
            this.destID = _root.paths[this.dSeg][_root["char" + this.ultDestID].dSeg][random(_root.paths[this.dSeg][_root["char" + this.ultDestID].dSeg].length)];
         }
         else
         {
            this.destID = _root.paths[this.dSeg][_root["char" + this.ultDestID].dSeg];
         }
      }
   }
   else if(this.ultDestText == "pickup")
   {
      if(!_root.member(this.destID,_root.paths[this.dSeg][_root["pu" + this.ultDestID].dSeg]))
      {
         this.destText = "seg";
         if(_root.paths[this.lastGroundSeg][_root["pu" + this.ultDestID].dSeg].length > 0)
         {
            this.destID = _root.paths[this.lastGroundSeg][_root["pu" + this.ultDestID].dSeg][random(_root.paths[this.lastGroundSeg][_root["pu" + this.ultDestID].dSeg].length)];
         }
         else
         {
            this.destID = _root.paths[this.dSeg][_root["pu" + this.ultDestID].dSeg];
         }
      }
   }
}
function within()
{
   return this._x > _root.segPoints[this.destID][0] && this._x < _root.segPoints[this.destID][2];
}
function withinSeg(segID, distance)
{
   return this._x > _root.segPoints[segID][0] - distance && this._x < _root.segPoints[segID][2] + distance;
}
function findDSegFor(charID)
{
   fseg = 1;
   while(fseg <= _root.numSegs)
   {
      if(_root["seg" + fseg].hitTest(_root["char" + charID]._x,_root["char" + charID]._y + 2,true) && !_root["seg" + fseg].hitTest(_root["char" + charID]._x,_root["char" + charID]._y,true) && _root["char" + charID].ySpeed > 0)
      {
         return fseg;
      }
      fseg++;
   }
   return -1;
}
function newDestChar(charID, calledFrom)
{
   bailAfter10 = 0;
   while(bailAfter10 < 10)
   {
      newAttempt = random(_root.numChars) + 1;
      if(!(_root["char" + charID].ultDestText == "char" && newAttempt == _root["char" + charID].ultDestID) && _root["char" + newAttempt].hp > 0 && _root["char" + newAttempt].team != _root["char" + charID].team)
      {
         _root["char" + charID].ultDestText = "char";
         _root["char" + charID].ultDestID = newAttempt;
         return newAttempt;
      }
      bailAfter10++;
   }
   return 0;
}
function member(num, arr)
{
   if(arr.length > 0)
   {
      for(srch in arr)
      {
         if(arr[srch] == num)
         {
            return true;
         }
      }
   }
   else if(num == arr)
   {
      return true;
   }
   return false;
}
function deleteMe(dhandle)
{
   if(_root.dhandle != undefined && _root.dhandle != _root)
   {
      trace("PROBLEM!");
      _root.dhandle.swapDepths(14888);
      _root.dhandle.unloadMovie();
      _root.dhandle.removeMovieClip();
      unloadMovie(_root.dhandle);
      removeMovieClip(_root.dhandle);
      if(_root.dhandle == undefined)
      {
         trace("SUCCESS!");
      }
   }
}
function createPro(id, sx, sy, xsc, xs, ys)
{
   _root.attachMovie(_root.proData[id][0],"pro" + _root.proIter,_root.proIter + 9999);
   _root["pro" + _root.proIter]._x = sx;
   _root["pro" + _root.proIter]._y = sy;
   _root["pro" + _root.proIter]._xscale = xsc;
   _root["pro" + _root.proIter].xSpeed = xs;
   _root["pro" + _root.proIter].ySpeed = ys;
   _root["pro" + _root.proIter]._rotation = -180 - Math.atan2(ys,- Math.abs(xs)) * 57.3;
   _root["pro" + _root.proIter].damage = _root.proData[id][1];
   _root["pro" + _root.proIter].forceX = _root.proData[id][2];
   _root["pro" + _root.proIter].forceY = _root.proData[id][3];
   _root["pro" + _root.proIter].hurtFrames = _root.proData[id][4];
   _root["pro" + _root.proIter].impactClip = _root.proData[id][5];
   _root["pro" + _root.proIter].impactClipBlocked = _root.proData[id][6];
   _root.pros.push(_root.proIter);
   _root.proIter++;
}
function createPart(id, sx, sy, xsc, xs, ys, func)
{
   _root.attachMovie(_root.partData[id][0],"part" + _root.partIter,_root.partIter);
   _root["part" + _root.partIter].id = _root.partIter;
   _root["part" + _root.partIter]._x = sx;
   _root["part" + _root.partIter]._y = sy;
   _root["part" + _root.partIter]._xscale = xsc;
   _root["part" + _root.partIter]._yscale = Math.abs(xsc);
   _root["part" + _root.partIter].xSpeed = xs;
   _root["part" + _root.partIter].ySpeed = ys;
   if(Math.abs(xs) > 0 || Math.abs(ys) > 0)
   {
      _root["part" + _root.partIter]._rotation = -180 - Math.atan2(ys,- Math.abs(xs)) * 57.3;
   }
   _root["part" + _root.partIter].gravity = _root.partData[id][1];
   _root["part" + _root.partIter].bounce = _root.partData[id][2];
   _root["part" + _root.partIter].behave = func;
   _root["part" + _root.partIter].arrayID = _root.partIter;
   _root.parts.push(_root.partIter);
   _root.recentPart = _root.partIter;
   do
   {
      _root.partIter++;
      if(_root.partIter > 600)
      {
         _root.partIter = 100;
         trace("WRAPS AROUND");
      }
   }
   while(_root.member(_root.partIter,_root.parts));
}
function locomotePro(incX, incY, id, owner)
{
   this.factor = 1;
   if(Math.abs(incX) > 5 && Math.abs(incX) > Math.abs(incY))
   {
      this.factor = incX / 5;
   }
   else if(Math.abs(incY) > 5 && Math.abs(incY) > Math.abs(incX))
   {
      this.factor = incY / 5;
   }
   if(this.factor == 0)
   {
      this.factor = 0.1;
   }
   this.subIncX = incX / Math.abs(this.factor);
   this.subIncY = incY / Math.abs(this.factor);
   this.incdY = 0;
   this.incd = 0;
   while(Math.abs(this.incd) <= Math.abs(incX))
   {
      trace(this.subIncX + " -> " + this.incd + "<" + Math.abs(incX));
      if(Math.abs(this.subIncX) < 0.5 && Math.abs(this.subIncY) < 0.5)
      {
         return undefined;
      }
      this.incdY += this.subIncY;
      vict = _root.hitPro(_root["pro" + id]._x + this.incd,_root["pro" + id]._y + this.incdY,1);
      this.victAlive = _root["char" + vict].hp > 0;
      if(vict < 10 && vict != _root["pro" + id].owner)
      {
         if(_root["char" + vict].invincibility <= 0)
         {
            _root.playSoundOnce("hit" + vict,"entryWound");
            takeHit(vict,_root["pro" + id].damage,_root["pro" + id].forceX * _root.signOf(_root["pro" + id].xSpeed),_root["pro" + id].forceY,_root["pro" + id].hurtFrames);
            if(!_root.preserveData.meatMedal && this.victAlive && _root["char" + vict].hp <= 0 && _root["pro" + id].owner != 0 && _root["char" + _root["pro" + id].owner].team != _root.char1.team && _root["char" + _root["pro" + id].owner].team == _root["char" + vict].team)
            {
               unlockMedal("Meat Shield");
               _root.preserveData.meatMedal = true;
            }
         }
         if(_root["pro" + id].impactClip != 0)
         {
            impactX = (_root["pro" + id]._x + this.incd + _root["char" + vict]._x) / 2;
            impactY = (_root["pro" + id]._y + this.incdY + random(10) + _root["char" + vict]._y - 30) / 2;
            if(_root["pro" + id].impactClip == 3)
            {
               _root.createPart(_root["pro" + id].impactClip,impactX,impactY,60,0,0,_root.explosionParticle);
               _root.playSoundOnce("explo","exploSound");
            }
            else
            {
               _root.createPart(_root["pro" + id].impactClip,impactX,impactY,- _root["pro" + id]._xscale,0,0,_root.playOnceParticle);
               _root["part" + _root.recentPart]._rotation = _root["pro" + id]._rotation + 15 - random(30);
            }
            _root["part" + _root.recentPart]._yscale -= 200 * random(2);
         }
         for(prs in _root.pros)
         {
            if(_root.pros[prs] == id)
            {
               _root.pros.splice(prs,1);
            }
         }
         _root["pro" + id].removeMovieClip();
         break;
      }
      this.proHitSeg = 1;
      while(this.proHitSeg <= _root.numSegs)
      {
         if(_root["seg" + this.proHitSeg].hitTest(_root["pro" + id]._x + this.incd,_root["pro" + id]._y + this.incdY,true))
         {
            if(_root["pro" + id].impactClipBlocked != 0)
            {
               _root.createPart(_root["pro" + id].impactClipBlocked,_root["pro" + id]._x + this.incd - 30,_root["pro" + id]._y + this.incdY,100,0,0,_root.playOnceParticle);
            }
            for(prs in _root.pros)
            {
               if(_root.pros[prs] == id)
               {
                  _root.pros.splice(prs,1);
               }
            }
            _root["pro" + id].removeMovieClip();
            return undefined;
         }
         this.proHitSeg++;
      }
      this.incd += this.subIncX;
   }
   if(Math.abs(this.incd) >= Math.abs(incX))
   {
      _root["pro" + id]._x += incX;
      _root["pro" + id]._y += incY;
   }
}
function locomotePart(incX, incY, id, owner)
{
   traX = 0;
   while(Math.abs(traX) < Math.abs(incX))
   {
      if(!unob2(_root["part" + id]._x + traX,_root["part" + id]._y))
      {
         _root["part" + id].xSpeed *= -0.8;
         break;
      }
      traX += 2 * _root.signOf(incX);
   }
   if(Math.abs(traX) > 0)
   {
      _root["part" + id]._x += traX - 1;
   }
   delete traX;
   traY = 0;
   while(Math.abs(traY) < Math.abs(incY))
   {
      if(!unob2(_root["part" + id]._x,_root["part" + id]._y + traY))
      {
         if(incY < 0)
         {
            _root["part" + id].ySpeed = Math.abs(_root["part" + id].ySpeed) * 0.8;
         }
         else
         {
            _root["part" + id].xSpeed = 0;
            _root["part" + id].ySpeed = 0;
            _root["part" + id].gravity = 0;
         }
         break;
      }
      traY += 2 * _root.signOf(incY);
   }
   if(Math.abs(traY) > 0)
   {
      _root["part" + id]._y += traY - 1;
   }
   delete traY;
}
function unob2(anX, aY)
{
   searchSegs = 1;
   while(searchSegs <= _root.numSegs)
   {
      if(_root["seg" + searchSegs].hitTest(anX,aY,true))
      {
         return false;
      }
      searchSegs++;
   }
   return true;
}
function removePart(arrID)
{
   _root.parti--;
   for(findPart in parts)
   {
      if(_root["part" + parts[findPart]].arrayID == arrID)
      {
         parts.splice(findPart,1);
         return undefined;
      }
   }
}
function dynamicCreate(textHandle, libraryLinkage, amtToCreate, numStart, depthStart)
{
   dc = numStart;
   while(dc < numStart + amtToCreate)
   {
      _root.attachMovie(libraryLinkage,textHandle + (numStart + dc - 1),depthStart + dc - 1);
      dc++;
   }
   delete dc;
}
function dynamicDestroy(textHandle, amtToDestroy, numStart)
{
   dd = numStart;
   while(dd < numStart + amtToDestroy)
   {
      _root["textHandle" + (numStart + dd - 1)].removeMovieClip();
      dd++;
   }
   delete dd;
}
function getMostRemoteSpawn(teamID)
{
   highestCombined = 0;
   highestCombinedID = 1;
   sps = 1;
   while(sps < spawnPoints.length)
   {
      lowestCombined = 9999;
      lowestCombinedID = 1;
      allOpps = 0;
      while(allOpps < _root["char" + teams[teamID][0]].opponents.length)
      {
         currentCombined = Math.abs(spawnPoints[sps][0] - _root["char" + _root["char" + teams[teamID][0]].opponents[allOpps]]._x) + Math.abs(spawnPoints[sps][1] - _root["char" + _root["char" + teams[teamID][0]].opponents[allOpps]]._y);
         if(currentCombined < lowestCombined)
         {
            lowestCombined = currentCombined;
         }
         allOpps++;
      }
      if(lowestCombined > highestCombined)
      {
         highestCombined = lowestCombined;
         highestCombinedID = sps;
      }
      sps++;
   }
   return highestCombinedID;
}
function addToTeam(charID, teamID)
{
   if(teams[teamID] == undefined)
   {
      teams[teamID] = new Array();
   }
   teams[teamID].push(charID);
   _root["char" + charID].team = teamID;
   otherTeams = 1;
   while(otherTeams <= teams.length)
   {
      if(otherTeams != teamID)
      {
         otherTeams2 = 0;
         while(otherTeams2 < teams[otherTeams].length)
         {
            _root["char" + charID].opponents.push(teams[otherTeams][otherTeams2]);
            _root["char" + teams[otherTeams][otherTeams2]].opponents.push(charID);
            otherTeams2++;
         }
      }
      otherTeams++;
   }
}
function survivalReport()
{
   _root.attachMovie("survivalReport","survReport",11097);
   _root.survReport._y = 80;
   _root.survReport.killsText.text = _root.survivalKills;
   if(_root.survivalKills >= 5 && _root.preserveData.difficulty >= 3 && !_root.preserveData.horrorMedal)
   {
      _root.preserveData.horrorMedal = true;
      unlockMedal("Survival Horror");
   }
   if(_root.survivalKills > _root.preserveData.survivalBest)
   {
      _root.preserveData.survivalBest = _root.survivalKills;
   }
   else
   {
      _root.survReport.overallRec._visible = false;
   }
   _root.survReport.overallRecText.text = _root.preserveData.survivalBest;
   if(_root.survivalKills > _root.preserveData.survivalRecords[_root.charSelect[1]])
   {
      _root.earnedGG = (_root.survivalKills - preserveData.survivalRecords[_root.charSelect[1]]) * 25;
      if(root.earnedGG < 0)
      {
         _root.earnedGG = 0;
      }
      _root.preserveData.groundsGold += _root.earnedGG;
      _root.survReport.earnedGGText.text = _root.earnedGG;
      _root.preserveData.survivalRecords[_root.charSelect[1]] = _root.survivalKills;
   }
   else
   {
      _root.survReport.characterRec._visible = false;
      _root.survReport.earnedGGText.text = 0;
   }
   _root.survReport.characterRecText.text = _root.preserveData.survivalRecords[_root.charSelect[1]];
   surr = 1;
   while(surr <= 13)
   {
      _root.survReport["kills" + surr + "Text"].text = Math.floor((_root.survivalKills - 1) / 12) + (_root.survivalKills % 12 >= surr) + (_root.survivalKills == 0);
      _root.survReport["port" + surr].gotoAndStop(surr);
      surr++;
   }
   _root.routineMedalCheck();
}
function checkForWin(teamID)
{
   _root.routineMedalCheck();
   if(_root.matchDuration < 300 || _root.preserveData.playMode == 5)
   {
      return undefined;
   }
   allts = 1;
   while(allts <= _root.numChars)
   {
      if(_root["char" + allts].team != teamID && _root["char" + allts]._alpha >= 99 && (_root["char" + allts].hp > 0 || _root["char" + allts].curPlaying || _root["char" + allts].charIn._currentframe != 9) || _root.winningTeam != 0)
      {
         return false;
      }
      allts++;
   }
   if(_root.preserveData.playMode == 1 && _root.charSelect[1] == 11 && _root.levelID == 3)
   {
      if(_root.char1.hp <= 0)
      {
         _root.winningTeam = 2;
         return true;
      }
      if(_root.henchKills >= _root.preserveData.difficulty * 10 - 6)
      {
         _root.winningTeam = 1;
         return true;
      }
      _root.henchKills += 3;
      _root.char1.hp += 20;
      _root.char1.registerDamage();
      _root.playSoundOnce("explo","smallExploSound");
      threes = 2;
      while(threes <= 4)
      {
         _root.createPart(3,_root["char" + threes]._x,_root["char" + threes]._y,100,0,0,_root.playOnceParticle);
         _root["char" + threes].firstLoad = true;
         _root["char" + threes].transformTime = undefined;
         _root.loadCharacter(12,threes,false);
         _root["char" + threes].xSpeed = 0;
         _root["char" + threes].ySpeed = 0;
         _root["char" + threes].hurtFrames = 0;
         _root["char" + threes].cullInput = 30;
         _root["char" + threes].registerDamage();
         threes++;
      }
      return false;
   }
   if(_root.preserveData.playMode == 4)
   {
      if(_root.char1.hp <= 0)
      {
         _root.pauseAll();
         _root.pauseFor = 0;
         _root.paused = true;
         _root.winningTeam = 2;
         _root.survivalReport();
      }
      else
      {
         _root.char1.hp += 40 / (1 + _root.survivalKills / 10);
         _root.char1.registerDamage();
         _root.playSoundOnce("explo","smallExploSound");
         _root.createPart(3,_root.char2._x,_root.char2._y,100,0,0,_root.playOnceParticle);
         _root.survivalKills++;
         _root.recentSpawnChar++;
         if(_root.recentSpawnChar == 12)
         {
            _root.recentSpawnChar = 13;
         }
         if(_root.recentSpawnChar == 14)
         {
            _root.recentSpawnChar = 1;
         }
         _root.char2.firstLoad = true;
         _root.char2.transformTime = undefined;
         _root.loadCharacter(_root.recentSpawnChar,2,false);
         _root.char2.xSpeed = 0;
         _root.char2.ySpeed = 0;
         _root.char2.hurtFrames = 0;
         _root.char2.cullInput = 30;
         _root.char2.registerDamage();
      }
      return false;
   }
   trace("===============");
   trace("WIN!");
   trace("===============");
   return true;
}
function win(winTeamID)
{
   delete checkForWin;
   if(_root.playerPickups > 1 && !_root.preserveData.hoarderMedal && _root.AICharacterExists())
   {
   }
   if(_root.char5)
   {
      _root.createPart(6,_root.char5._x,_root.char5._y - 40,100,0,0,_root.playOnceParticle);
      _root.char5.removeMovieClip();
   }
   winningTeam = winTeamID;
   if(winningTeam == _root.char1.team)
   {
      _root.preserveData.matchesWon++;
      if(_root.char1._currentframe == 12 && _root.char1.transformTime == undefined && !_root.preserveData.henchMedal && _root.AICharacterExists())
      {
         unlockMedal("15 Minutes of Fame");
         _root.preserveData.henchMedal = true;
      }
   }
   else
   {
      _root.preserveData.matchesLost++;
   }
   pauseAll();
   paused = true;
   _root.qualityUp();
   attachMovie("battleReport","battleReport",16001);
   charCount = 1;
   while(charCount <= numChars)
   {
      battleReport["char" + charCount]._x += (4 - numChars) * 55;
      battleReport["char" + charCount].portrait.gotoAndStop(_root.charSelect[charCount]);
      battleReport["char" + charCount].charNameText.text = _root.charNames[_root.charSelect[charCount]];
      battleReport["char" + charCount].killsText.text = _root["char" + charCount].kills;
      battleReport["char" + charCount].dmgDealtText.text = _root["char" + charCount].dmgDealt;
      battleReport["char" + charCount].dmgTakenText.text = _root["char" + charCount].dmgTaken;
      battleReport["char" + charCount].survivalTimeText.text = Math.floor(_root["char" + charCount].survivalTime / 1440) + "m " + Math.floor(_root["char" + charCount].survivalTime / 24) % 60 + "s";
      charCount++;
   }
   charCount;
   while(charCount <= 4)
   {
      battleReport["char" + charCount].unloadMovie();
      charCount++;
   }
   if(_root.playMode == 1)
   {
      if(winningTeam == _root.char1.team)
      {
         battleReport.banner.text = _root.preserveData.pname + " passes judgement";
         if(_root.levelID >= 3)
         {
            if(_root.char1.transformTime == undefined)
            {
               _root.preserveData.storyCompleted[_root.char1._currentframe] = true;
            }
            else
            {
               _root.preserveData.storyCompleted[10] = true;
            }
            battleReport.button1.gotoAndStop(3);
            battleReport.button2.gotoAndStop(3);
         }
         else
         {
            battleReport.button1.gotoAndStop(1);
            battleReport.button2.gotoAndStop(1);
         }
      }
      else
      {
         battleReport.banner.text = _root.preserveData.pname + " gets blammed";
         battleReport.button1.gotoAndStop(2);
         battleReport.button2.gotoAndStop(2);
      }
   }
   else if(_root.playMode == 3)
   {
      if(winningTeam == _root.char1.team)
      {
         if(!_root.preserveData.challengeCompleted[_root.preserveData.challengeID])
         {
            _root.preserveData.groundsGold += 150;
            _root.preserveData.challengeCompleted[_root.preserveData.challengeID] = true;
         }
         else
         {
            _root.preserveData.groundsGold += 30;
         }
         battleReport.banner.text = "Challenge completed!";
         battleReport.button1.gotoAndStop(2);
         battleReport.button2.gotoAndStop(5);
      }
      else
      {
         battleReport.banner.text = "Challenge failed";
         battleReport.button1.gotoAndStop(2);
         battleReport.button2.gotoAndStop(2);
      }
   }
   else if(_root.playMode == 2)
   {
      if(winningTeam == 1)
      {
         bnstr = "Your";
      }
      else
      {
         bnstr = "Enemy";
      }
      battleReport.banner.text = bnstr + " team wins daily feature";
      delete bnstr;
      battleReport.button1.gotoAndStop(2);
      battleReport.button2.gotoAndStop(2);
   }
   _root.routineMedalCheck();
}
function ir(num, n1, n2)
{
   if(num >= n1 && num <= n2)
   {
      return true;
   }
   return false;
}
function numBetween(num, n1, n2)
{
   if(num < n1)
   {
      return n1;
   }
   if(num > n2)
   {
      return n2;
   }
   return num;
}
function signOf(nm)
{
   if(nm == 0)
   {
      return 1;
   }
   return Math.abs(nm) / nm;
}
function setFactors(cID, factr)
{
   _root["char" + cID].maxFactor = factr;
   setf1 = 0;
   while(setf1 <= 4)
   {
      setf2 = 0;
      while(setf2 <= _root["char" + cID].hitFrames[setf1].length)
      {
         _root["char" + cID].hitFrames[setf1][setf2][5] = factr;
         setf2++;
      }
      setf1++;
   }
   delete setf1;
   delete setf2;
}
function adjustFactors(cID, factr)
{
   setf1 = 0;
   while(setf1 <= 4)
   {
      setf2 = 0;
      while(setf2 <= _root["char" + cID].hitFrames[setf1].length)
      {
         if(_root["char" + cID].hitFrames[setf1][setf2][5] + factr < _root["char" + cID].maxFactor)
         {
            _root["char" + cID].hitFrames[setf1][setf2][5] += factr;
         }
         else
         {
            _root["char" + cID].hitFrames[setf1][setf2][5] = _root["char" + cID].maxFactor;
         }
         setf2++;
      }
      setf1++;
   }
   delete setf1;
   delete setf2;
}
function initializeAI(clipID)
{
   _root["char" + clipID].behaveAI = _root.behaveAI;
   _root["char" + clipID].AIcontrolled = true;
   _root["char" + clipID].agg = 10 + 30 * _root.preserveData.difficulty;
   _root["char" + clipID].intel = 35 + 20 * _root.preserveData.difficulty;
   _root["char" + clipID].fear = 35;
   _root["char" + clipID].wander = 0;
   _root["char" + clipID].damageLead = 0;
   _root["char" + clipID].ultDestText = "seg";
   _root["char" + clipID].ultDestID = 1;
   _root["char" + clipID].aerialAttack = false;
   _root["char" + clipID].latelyX = _root["char" + clipID]._x;
   _root["char" + clipID].latelyY = _root["char" + clipID]._y;
   _root["char" + clipID].boredom = 0;
   _root["char" + clipID].voluntaryWait = 0;
}
function loadCharacter(charID, clipID, human)
{
   if(_root["char" + clipID] == undefined)
   {
      _root.numChars++;
      _root.attachMovie("characters","char" + clipID,clipID);
      _root["char" + clipID].firstLoad = true;
   }
   _root["char" + clipID].gotoAndStop(charID);
   _root["char" + clipID].charIn.gotoAndStop(4);
   _root["char" + clipID].charIn.spriteIn.stop();
   _root["char" + clipID].charIn.col = new Color(_root["char" + clipID].charIn);
   _root["char" + clipID].col = new Color(_root["char" + clipID]);
   _root["char" + clipID].curPlaying = true;
   _root["char" + clipID].parryCount = 0;
   if(_root["char" + clipID].transformTime != undefined)
   {
      _root["char" + clipID].transformTime = 250 + random(250);
   }
   if(_root["char" + clipID].firstLoad)
   {
      trace("FIRST LOAD");
      _root["char" + clipID].id = clipID;
      _root["char" + clipID].prevSeg = -1;
      _root["char" + clipID].opponents = new Array();
      _root["char" + clipID]._x = _root.spawnPoints[clipID][0];
      _root["char" + clipID]._y = _root.spawnPoints[clipID][1];
      _root["char" + clipID].cullInput = 50;
      _root["char" + clipID].mostRecentKS = 0;
      _root["char" + clipID].mostRecentKD = 0;
      _root["char" + clipID].lastStrikeHit = false;
      _root["char" + clipID].lastLastA = 0;
      _root["char" + clipID].lastA = -1;
      _root["char" + clipID].heavy = 0;
      _root["char" + clipID].pitfalls = 0;
      _root["char" + clipID].invincibility = 0;
      _root["char" + clipID].justBlocked = 0;
      _root["char" + clipID].rage.gotoAndStop(3);
      _root["char" + clipID].nativeXScale = 100;
      _root["char" + clipID].nativeYScale = 100;
      _root["char" + clipID].xSpeed = 0;
      _root["char" + clipID].ySpeed = 0;
      _root["char" + clipID].dSeg = 0;
      _root["char" + clipID].freshS = true;
      _root["char" + clipID].freshD = true;
      _root["char" + clipID].lastPressed = "";
      _root["char" + clipID].hurtFrames = 0;
      _root["char" + clipID].frameActions = new Array();
      _root["char" + clipID].quickCombo = new Array();
      _root["char" + clipID].fierceCombo = new Array();
      _root["char" + clipID].hitFrames = new Array();
      _root["char" + clipID].behave = _root.behave;
      _root["char" + clipID].locomoteX = _root.locomoteX;
      _root["char" + clipID].locomoteY = _root.locomoteY;
      _root["char" + clipID].unobstructed = _root.unobstructed;
      _root["char" + clipID].goto = _root.goto;
      _root["char" + clipID].setState = _root.setState;
      _root["char" + clipID].frmAct = _root.frmAct;
      _root["char" + clipID].checkForHits = _root.checkForHits;
      _root["char" + clipID].updateDest = _root.updateDest;
      _root["char" + clipID].chooseNextSeg = _root.chooseNextSeg;
      _root["char" + clipID].within = _root.within;
      _root["char" + clipID].withinSeg = _root.withinSeg;
      _root["char" + clipID].findProjectileFrame = _root.findProjectileFrame;
      _root["char" + clipID].registerDamage = _root.registerDamage;
      if(!human)
      {
         _root["char" + clipID].AIcontrolled = true;
         _root["char" + clipID].AIcounter = 0;
         initializeAI(clipID);
      }
      _root["char" + clipID].onEnterFrame = function()
      {
         this.behave();
      };
      _root["char" + clipID].curComboID = 0;
      _root["char" + clipID].dmgDealt = 0;
      _root["char" + clipID].dmgTaken = 0;
      _root["char" + clipID].survivalTime = 0;
      _root["char" + clipID].kills = 0;
      _root["char" + clipID].lastDSeg = -1;
   }
   else
   {
      trace("wants to maintain status");
      if(_root["char" + clipID].rageMode > 0)
      {
         trace("wants to maintain rage");
         _root["char" + clipID].rem = _root["char" + clipID].rageMode;
         _root["char" + clipID].setState(2);
         _root["char" + clipID].rageMode = _root["char" + clipID].rem;
      }
      else if(_root["char" + clipID].invincibility > 0)
      {
         trace("wants to maintain invincibility");
         _root["char" + clipID].rem = _root["char" + clipID].invicibility;
         _root["char" + clipID].setState(3);
         _root["char" + clipID].invicibility = _root["char" + clipID].rem;
      }
      else if(_root["char" + clipID].regeneration > 0)
      {
         trace("wants to maintain regeneration");
         _root["char" + clipID].rem = _root["char" + clipID].regeneration;
         _root["char" + clipID].setState(5);
         _root["char" + clipID].regeneration = _root["char" + clipID].rem;
      }
   }
   _root["char" + clipID].ciBirthX = _root["char" + clipID].charIn._x;
   _root["char" + clipID].idealDistance = 50;
   _root["char" + clipID].blockStamina = 300;
   _root["bs" + clipID].gotoAndStop(_root["bs" + clipID]._totalframes);
   if(charID == 1)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 22;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 5;
      _root["char" + clipID].proJD = 9;
      _root["char" + clipID].proJF = 13;
      _root["char" + clipID].proJU = 17;
      _root["char" + clipID].impactOffsetX = 0;
      _root["char" + clipID].impactOffsetY = -30;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 2;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 370;
         _root["char" + clipID].maxhp = 370;
      }
      _root["char" + clipID].idealDistance = 50;
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],[4,0,0,false],[3,0,0,false],[4,1,1,true],0,0,[23,-11,0,true,23,0,0,false,5,-15,44,true],0,0,0,0,0,0,0,0,0,0,[9,1,1,true,17,1,1,true,26,1,1,true,29,-5,1.5,false,36,1,1,true,28,-15,42,true],[3,-5,1.5,false,15,1,1,true,18,-5,1.5,false,24,1,1,true,27,-5,2.5,false,36,1,1,true,39,-5,1.5,false,56,1,1,true,5,-15,42,true,17,-15,42,true,28,-15,42,true,43,-15,43,true],[11,4,1,false,19,4,1,false,3,-15,41,false,13,-15,13,true],[1,-6,-6,false,15,4,1,false,17,-5,5,false,17,-6,-2,false,26,4,1,false,28,-7,9,false,28,-8,2,false,36,4,1,false,2,-15,43,true,3,-15,3,true,7,-15,3,true,11,-15,3,true,18,-15,13,true,30,-15,41,true],[11,7,1,false,21,7,1,false,33,7,1,false,55,7,1,false,3,-15,42,true,23,-15,43,true,40,-15,41,true,35,-15,4,true],[4,-13,0,true,8,-13,0,true,12,-12,0,true,16,-12,0,true,20,-12,0,true,2,-15,12,true,6,-15,12,true,10,-15,12,true,14,-15,12,true,18,-15,12,true]];
      _root["char" + clipID].quickCombo = [[8,20,10,16,20,18,25,20,27],0,[10,22,12,18,22,1],0,0];
      _root["char" + clipID].fierceCombo = [[35,21,37],[14,21,16,23,21,25,35,21,37,55,21,57],[18,23,16],[14,23,16,25,23,27],[10,24,12,32,24,34,53,24,35],[]];
      _root["char" + clipID].hitFrames = [[[3,3,8,2,0],[11,3,8,2,0],[19,3,12,2,-5,100,"hit2"],[30,5,20,3,-20,100,"hit2"]],[[7,4,11,2,0,100,"hit2"],[18,4,12,2,0,100,"hit2"],[30,6,14,2,0,100,"hit2"],[44,20,16,2,-55,100,"hit3"]],[[4,3,12,1,0,100,"hit1"],[13,4,16,4,0,100,"hit2"]],[[3,2,2,-1,-3],[5,2,2,1,-3],[7,2,2,-1,-3],[9,2,3,3,-3],[11,2,3,8,-5],[19,6,19,10,-15,100,"hit2"],[30,5,24,10,-5,100,"hit3"]],[[4,3,7,2,0],[17,5,14,2,0,100,"swordHit"],[25,4,9,2,0,100,"hit2"],[43,3,17,3,-3,100,"hit1"]],[]];
   }
   else if(charID == 2)
   {
      _root["char" + clipID].cqStart = 35;
      _root["char" + clipID].cfStart = 1;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 9;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = -100;
      _root["char" + clipID].impactOffsetY = -100;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 2;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 380;
         _root["char" + clipID].maxhp = 380;
      }
      _root["char" + clipID].idealDistance = 40;
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],[4,0,0,false],[6,0,0,false],[4,1,1,true],0,0,[60,-11,0,true,60,0,0,false,2,-15,31,true],0,0,0,0,0,0,0,0,0,0,[9,1,1,true,22,1,1,true,33,1,1,true,44,1,1,true],[12,1,1,true,23,1,1,true,42,1,1,true],[8,4,1,false,14,4,1,false,21,4,1,false],[11,4,1,false,22,4,1,false,30,4,1,false],[13,7,1,false,24,7,1,false,34,7,1,false,43,7,1,false,56,7,1,false,70,7,1,false],[3,-13,0,true,11,-12,0,true,2,-15,12,true,10,-15,12,true]];
      _root["char" + clipID].quickCombo = [[8,20,10,21,20,23,32,20,34,43,20,23],0,[7,22,9,13,22,15],0,[42,24,44,55,24,57,69,24,44]];
      _root["char" + clipID].fierceCombo = [0,[11,21,13,22,21,24],0,[10,23,12,21,23,23,29,23,23],[12,24,14,23,24,25],[]];
      _root["char" + clipID].hitFrames = [[[3,3,9,2,0,100,"hit1"],[14,3,10,2,0,100,"hit1"],[26,3,9,20,-10,100,"hit2"],[38,5,9,3,0,100,"hit2"]],[[6,7,11,0,0,100,"hit1"],[17,7,13,0,0,100,"hit1"],[30,9,16,25,-35,100,"hit3"]],[[2,4,10,1,-2,100,"hit1"],[9,6,13,2,-4,100,"hit2"],[17,4,16,8,-5,100,"hit1"]],[[4,4,16,1,-10,100,"hit1"],[15,3,18,0,-6,100,"hit2"],[25,3,14,20,-3,100,"hit3"]],[[8,3,12,0,0,100,"hit2"],[18,5,16,-2,0,100,"hit2"],[29,6,18,4,-50,100,"hit3"],[38,3,5,2,-20,100,"hit2"],[47,3,7,-2,0,100,"hit1"],[53,3,7,2,0,100,"hit1"],[64,3,7,0,0,100,"hit1"],[66,3,10,15,-18,100,"hit1"]],[]];
   }
   else if(charID == 3)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 20;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 9;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 3;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 266;
         _root["char" + clipID].maxhp = 266;
      }
      _root["char" + clipID].idealDistance = 75;
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],0,[3,0,0,false],[3,1,1,true],[11,7,4,true],0,[35,-11,0,true,35,0,0,false,1,-15,30,true,17,-15,1,true],0,0,0,0,0,0,0,0,0,0,[11,1,1,true,23,1,1,true,30,1,1,true,4,-5,2,false,24,-5,4,false,2,-15,24,true,17,-15,11,true,25,-15,26,true],[9,1,1,true,30,1,1,true,43,1,1,true,11,-15,25,true,33,-15,13,true],[11,4,1,true,23,4,1,true,3,-5,2,true,16,-5,4,true,13,-15,24,true],[12,4,1,true,22,4,1,true,31,4,1,true,39,4,1,true,5,-5,3,false,5,-6,-4,false,14,-5,4,false,17,-6,-4,false,23,-7,0,false,24,-15,3,true,31,-15,3,true],[11,7,4,true,19,7,4,true,31,7,4,true,47,7,4,true,76,7,4,true,5,-5,3,true,13,-5,3,true,20,-5,-4,true,37,-5,5,true,59,-5,-8,true,21,-15,25,true,39,-15,11,true,59,-15,28,true],[8,-13,0,true,16,-12,0,true,2,-15,29,true,11,-15,29,true]];
      _root["char" + clipID].quickCombo = [[10,20,12,22,20,24],0,[10,22,12,22,22,1],0,[10,24,12,22,24,1],0];
      _root["char" + clipID].fierceCombo = [0,[8,21,10,29,21,31,42,21,31],0,[11,23,13,21,23,23,30,23,32,38,23,23],[30,24,32,46,24,48],[]];
      _root["char" + clipID].hitFrames = [[[4,3,6,2,0],[15,3,4,2,0],[17,4,9,2,-5],[26,10,15,1,-50]],[[5,5,11,2,0,100,"hit2"],[21,8,15,4,0,100,"hit3"],[34,1,1,0,0],[35,1,1,0,0],[36,1,1,0,0],[37,1,8,40,-10,100,"hit1"]],[[3,3,10,0,-3],[16,5,15,15,0]],[[4,6,4,-2,-3,100,"hit2"],[17,7,14,1,-35,100,"swordHit"],[28,3,6,0,-5,100,"whip"],[35,6,13,10,-20,100,"whip"]],[[5,3,7,2,0],[13,4,12,3,0],[24,4,10,-2,0],[26,1,2,1,0],[27,1,2,1,0],[28,6,2,1,0],[39,9,12,0,-10,100,"swordHit"],[58,5,20,60,-5,100,"hit3"]],[]];
   }
   else if(charID == 4)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 25;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 14;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = -100;
      _root["char" + clipID].impactOffsetY = -100;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 3;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 320;
         _root["char" + clipID].maxhp = 320;
      }
      _root["char" + clipID].idealDistance = 40;
      _root["char" + clipID].frameActions = [0,0,0,[2,4,1,true],[2,0,0,false],[3,0,0,false],[4,1,1,true],0,0,[18,-11,0,true,18,0,0,false,2,-15,40,true],0,0,0,0,0,0,0,0,0,0,[7,1,1,true,17,1,1,true,30,1,1,true,43,1,1,true,19,-15,37,true,32,-15,39,true],[12,1,1,true,26,1,1,true,44,1,1,true,4,-5,5,true,16,-5,3,true,25,8,true,3,-15,39,true,15,-15,38,true,30,-15,38,true],[16,4,2,false,29,4,2,false,40,4,2,false,50,4,2,false,62,4,2,false,75,4,2,false,31,-15,39,true,41,-15,39,true,52,-15,39,true,63,-15,37,true],[17,4,2,false,24,4,2,false,37,4,2,false],[14,7,1,true,24,7,1,true,33,7,1,true,45,7,1,true,58,7,1,true,66,-6,-10,true,66,-5,10,true,66,-10,-5,true,66,23,38,true,39,-15,39,true,48,-15,38,true,63,-15,37,true],[13,-13,0,true,26,-12,0,true,7,-15,23,true,20,-15,23,true]];
      _root["char" + clipID].quickCombo = [[6,20,8,16,20,18,29,20,31],0,[15,22,17,28,22,30,39,22,41,49,22,51,61,22,63],0,[13,24,15,22,24,3,57,24,49]];
      _root["char" + clipID].fierceCombo = [0,[11,21,13,25,21,27],[70,22,30],[16,23,18,23,23,25],[32,24,34,44,24,46,57,24,59],[]];
      _root["char" + clipID].hitFrames = [[[3,3,8,2,0,100,"hit1"],[10,6,10,6,0,100,"hit2"],[22,4,12,0,0],[23,4,4,0,-30],[33,8,14,20,0,100,"hit3"]],[[5,6,10,2,-25,100,"hit2"],[17,8,12,2,0,100,"hit1"],[32,10,14,5,-60,100,"hit3"]],[[8,2,3,2,-1,100,"hit1"],[10,2,3,2,-1,100,"hit1"],[12,5,3,2,-1,100,"hit1"],[20,2,3,2,-1,100,"hit1"],[22,2,3,2,-1,100,"hit1"],[24,5,5,2,-1,100,"hit1"],[32,4,5,2,-1],[42,4,6,2,-1],[53,4,7,2,-1],[64,4,8,2,-1,100,"hit3"]],[[10,8,18,2,-8],[18,9,18,2,-8],[26,10,18,2,-8],[38,10,15,4,-4],[40,10,15,10,-8]],[[6,6,8,0,0],[19,6,8,0,0],[29,6,11,2,-10],[41,9,5,20,-10],[52,6,8,4,-6]],[]];
   }
   else if(charID == 5)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 32;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 29;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = -100;
      _root["char" + clipID].impactOffsetY = -100;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 4;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 230;
         _root["char" + clipID].maxhp = 230;
      }
      _root["char" + clipID].idealDistance = 60;
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],[1,0,0,false],[7,0,0,false],[4,1,1,true],0,0,[28,-11,0,true,28,0,0,false,2,-15,51,true],0,0,0,0,0,0,0,0,0,0,[8,1,1,true,21,1,1,true,39,1,1,true,31,-5,5,true],[11,1,1,true,23,1,1,true,41,1,1,true,4,-5,4,true,16,-5,4,true,3,-15,15,true,15,-15,16,true,31,-15,17,true],[9,4,1,false,14,4,1,false,27,4,1,false,2,-6,-3,true,11,-6,-2,true,2,-15,15,true,11,-15,16,true],[11,4,1,false,26,4,1,false,37,4,1,false,44,4,1,false,5,-6,-2,true,20,-6,-4,true,33,-5,2,true,33,-6,-2,true,40,-5,2,true,40,-6,-2,true],[9,7,1,true,18,7,1,true,31,7,1,true,44,7,1,true,54,7,1,true,66,7,1,true,74,7,1,true,11,-15,16,true,21,-15,16,true,33,-15,17,true,49,-15,15,true],[28,-13,0,true,49,-12,0,false,14,-15,18,true,36,-15,18,true]];
      _root["char" + clipID].quickCombo = [[7,20,9,20,20,22],0,[8,22,10,13,22,15],0,[8,24,10,17,24,19]];
      _root["char" + clipID].fierceCombo = [0,[10,21,12,22,21,24],0,[10,23,12,25,23,27,36,23,38,43,23,38],[43,24,45,53,24,55,65,24,67,73,24,67],[]];
      _root["char" + clipID].hitFrames = [[[2,3,6,2,0,100,"swordHit"],[14,8,10,0,-40,100,"hit2"],[25,6,8,-8,-20,100,"hit1"],[31,5,10,18,-8,100,"hit3"]],[[4,5,10,2,0,100,"swordHit"],[16,5,12,2,0,100,"swordHit"],[32,8,5,-5,-5,100,"hit3"],[33,8,14,4,-60,100,"hit1"]],[[2,5,9,1,-14,100,"hit2"],[11,6,12,1,-4,100,"hit1"],[21,4,16,14,-5,100,"hit2"]],[[5,6,8,1,-6,100,"swordHit"],[20,8,6,0,-24,100,"hit3"],[33,5,5,5,-10,100,"swordHit"],[40,5,5,5,-10,100,"hit2"]],[[2,3,5,1,0,100,"hit1"],[11,4,7,0,0,100,"hit1"],[23,4,8,3,-10,100,"hit2"],[34,6,5,2,0,100,"swordHit"],[48,3,10,0,-40,100,"swordHit"],[63,5,7,10,-15,100,"hit2"],[68,5,7,-10,-15,100,"hit2"],[72,5,7,10,-15,100,"hit2"]],[]];
   }
   else if(charID == 6)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 42;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 0;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = -100;
      _root["char" + clipID].impactOffsetY = -100;
      _root["char" + clipID].moveSpeed = 5;
      _root["char" + clipID].jumpSpeed = 17;
      _root["char" + clipID].shieldSoftness = 5;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 310;
         _root["char" + clipID].maxhp = 310;
      }
      _root["char" + clipID].idealDistance = 73;
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],[14,0,0,false],[5,0,0,false],[9,1,1,true],0,0,[2,-15,48,true,43,-11,0,true,43,0,0,false],0,0,0,0,0,0,0,0,0,0,[11,1,1,true,27,1,1,true,40,1,1,true,18,-5,4,true,2,-15,45,true,15,-15,46,true],[16,1,1,true,32,1,1,true,49,1,1,true,56,1,1,true,4,-5,4,true,16,-5,4,true,2,-15,46,true,37,-15,47,true],[14,4,1,false,22,4,1,false,45,4,1,false,6,-6,-3,true,26,-5,6,true,26,-6,-5,true,3,-15,45,true],[14,4,1,false,29,4,1,false,45,4,1,false,5,-6,-5,true,19,-6,-5,true,32,-6,-5,true,40,-5,5,true,16,-15,45,true,32,-15,47,true],[13,7,1,true,26,7,1,true,41,7,1,true,58,7,1,true,68,7,1,true,87,7,1,true,15,-15,47,true,28,-15,46,true,46,-15,45,true,60,-15,45,true,71,-15,46,true],[42,-13,0,true,5,-15,49,true]];
      _root["char" + clipID].quickCombo = [[10,20,12,26,20,28],0,[13,22,15,21,22,23],0,[12,24,14,25,24,27]];
      _root["char" + clipID].fierceCombo = [0,[15,21,17,31,21,33,48,21,50,53,21,50],0,[13,23,15,28,23,30],[57,24,59,67,24,69],[]];
      _root["char" + clipID].hitFrames = [[[4,3,8,2,0],[17,6,11,5,-10],[30,6,11,0,-40]],[[8,5,12,2,0,100,"hit2"],[19,5,13,2,0,100,"hit2"],[43,8,16,6,-4,100,"hit3"],[51,8,7,2,-3,100,"hit1"]],[[6,5,10,2,-10,100,"hit2"],[16,6,14,2,-7,100,"hit2"],[28,3,4,3,-3,100,"hit1"],[32,3,4,3,-3,100,"hit1"],[36,3,5,3,-3,100,"hit1"],[40,3,5,3,-3,100,"hit1"],[44,3,6,3,-3,100,"hit1"]],[[5,5,10,2,-10,100,"hit1"],[19,8,14,2,-13,100,"metalHit"],[35,5,22,16,-6,100,"hit3"]],[[5,5,7,2,-10,100,"hit1"],[16,5,12,0,-10,100,"hit1"],[32,9,15,12,-7,100,"hit3"],[49,6,8,0,-20],[60,3,10,0,35],[74,5,10,13,-10]],[]];
   }
   else if(charID == 7)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 41;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 0;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = -100;
      _root["char" + clipID].impactOffsetY = -100;
      _root["char" + clipID].moveSpeed = 5;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 3;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 390;
         _root["char" + clipID].maxhp = 390;
      }
      _root["char" + clipID].idealDistance = 55;
      _root["char" + clipID].frameActions = [0,0,[8,-15,14,true],[3,4,1,true],[10,0,0,false],[8,0,0,false,3,-15,12,true],[7,1,1,true],0,[6,0,0,false],[33,-11,0,true,33,0,0,false,2,-15,35,true],[7,0,0,false],0,0,0,0,0,0,0,0,0,[13,1,1,true,29,1,1,true,41,1,1,true,18,-5,7,true,35,-5,4,true,16,-15,33,true,31,-15,34,true],[12,1,1,true,45,1,1,true,56,1,1,true,80,1,1,true,70,-5,8,true,6,-15,32,true,17,-15,33,true,34,-15,11,true,47,-15,34,true,50,-15,11,true,54,-15,14,true,58,-15,33,true],[9,4,8,true,20,4,8,true,32,4,8,true,5,-5,4,true,16,-5,4,true,27,-5,5,true,27,-6,-5,true],[11,4,8,true,22,4,8,true,32,4,8,true,47,4,8,true,6,-6,-4,true,17,-6,-4,true,28,-6,-10,true,37,-6,-5,true,37,-5,5,true,2,-15,32,true,13,-15,32,true,24,-15,34,true,37,-15,3,true,41,-15,3,true,45,-15,3,true],[12,7,1,true,22,7,1,true,40,7,1,true,58,7,1,true,75,7,1,true,92,7,1,true,106,7,1,true,42,-15,33,true,44,-15,14,true,60,-15,33,true,62,-15,14,true,77,-15,32,true,94,-15,34,true],[29,1,1,true,3,-15,3,true,10,-15,7,true,28,-15,10,true]];
      _root["char" + clipID].quickCombo = [[12,20,14,28,20,30],0,[8,22,10,19,22,21],0,[12,24,14,21,24,23]];
      _root["char" + clipID].fierceCombo = [0,[11,21,13,44,21,46,55,21,57],0,[10,23,12,21,23,23,31,23,33],[57,24,59,74,24,76,91,24,93],[]];
      _root["char" + clipID].hitFrames = [[[4,6,8,0,-10,100,"hit1"],[18,9,10,0,0,100,"hit1"],[35,8,16,20,-15,100,"hit3"]],[[7,13,10,0,0,100,"hit2"],[28,9,14,2,-40,100,"swordHit"],[50,8,22,0,30,100,"swordHit"],[68,8,16,28,-20,100,"hit3"]],[[5,5,11,2,-6,100,"hit1"],[16,5,16,2,-8,100,"hit2"],[27,3,14,10,-3,100,"hit3"]],[[3,5,11,2,-6,100,"hit1"],[14,8,14,2,-6,100,"hit1"],[25,5,17,8,-15,100,"hit2"],[37,5,8,3,-1,100,"swordHit"],[40,5,12,0,-10,100,"swordHit"],[42,5,12,4,-5,100,"swordHit"]],[[4,5,8,0,-10,100,"hit2"],[15,9,12,0,10,100,"hit1"],[26,9,18,16,-12,100,"hit3"],[45,6,10,0,-20,100,"swordHit"],[52,6,12,0,-20,100,"hit1"],[64,6,16,0,-20,100,"swordHit"],[78,12,20,0,-40,100,"hit2"],[99,10,28,20,-15,100,"hit3"]],[]];
   }
   else if(charID == 8)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 56;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 0;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = -100;
      _root["char" + clipID].impactOffsetY = -100;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 2;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 300;
         _root["char" + clipID].maxhp = 300;
      }
      _root["char" + clipID].idealDistance = 59;
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],[5,0,0,false],[3,0,0,false],[4,1,1,true],0,[3,0,0,false],[2,-15,36,true,35,-11,0,true,35,0,0,false],[3,0,0,false],0,0,0,0,0,0,0,0,0,[11,1,1,true,20,1,1,true,28,1,1,true],[10,1,1,true,25,1,1,true,65,1,1,true,8,-14,41,false,23,-14,41,false,9,-15,6,true,24,-15,6,true,32,-15,9,true,40,-15,9,true,48,-15,9,true,56,-15,9,true],[11,4,5,false,22,4,5,false,35,4,5,false,29,-5,-8,true,29,-6,-6,true,29,-14,45,false,29,-15,6,true],[11,4,5,false,32,4,5,false,53,4,5,false,14,-6,-6,true,19,-6,-6,true,44,-5,-9,false,22,-14,64,false,39,-14,54,false,44,-14,54,false,5,-15,10,true,15,-15,5,true,22,-15,6,true],[13,7,1,true,28,7,1,true,55,7,1,true,74,7,1,true,92,7,1,true,125,7,1,true,35,-14,40,false,69,-14,70,false,87,-14,73,false,106,-14,75,false,31,-15,54,true,35,-15,6,true,63,-15,5,true,69,-15,6,true,80,-15,5,true,87,-15,6,true,96,-15,5,true,106,-15,6,true],[113,1,1,true,2,-15,55,true,30,-15,55,true,61,-15,55,true]];
      _root["char" + clipID].quickCombo = [[10,20,12,19,20,21],0,[10,22,12,21,22,23],0,[12,24,14,27,24,29]];
      _root["char" + clipID].fierceCombo = [0,[10,21,12,-24,21,26],0,[10,23,12,31,23,33],[73,24,75,91,24,93],[]];
      _root["char" + clipID].hitFrames = [[[5,3,6,0,0,100,"hit1"],[14,3,10,0,0,100,"hit1"],[23,8,15,10,-10,100,"hit2"]],[[9,8,14,0,-10,100,"hit2"],[24,8,14,0,-30,100,"hit2"],[32,1,2,4,-2],[36,1,2,4,-2],[40,1,2,4,-2],[44,1,2,4,-2],[48,1,2,4,-2],[52,1,2,4,-2],[56,1,2,4,-2],[60,1,2,4,-2],[64,1,2,4,-2]],[[5,4,10,0,-12,100,"hit1"],[16,4,13,2,-4,100,"hit1"],[29,6,16,20,-6,100,"hit2"]],[[6,5,10,10,-6,100,"hit2"],[22,7,17,2,-12,100,"hit2"],[39,5,16,4,-11,100,"hit2"],[44,8,16,15,-11,100,"hit2"]],[[6,8,6,0,-3,100,"hit1"],[17,9,12,0,-30,100,"hit2"],[35,9,22,16,-19,100,"hit2"],[69,7,14,0,-30,100,"hit2"],[87,8,18,0,-20,100,"hit2"],[106,10,18,17,-20,100,"hit3"]],[]];
   }
   else if(charID == 9)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 33;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 7;
      _root["char" + clipID].proJD = 19;
      _root["char" + clipID].proJF = 13;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = 0;
      _root["char" + clipID].impactOffsetY = -30;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 3;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 300;
         _root["char" + clipID].maxhp = 300;
      }
      _root["char" + clipID].idealDistance = 50;
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],[7,0,0,false],[2,-15,20,true,5,0,0,false],[4,1,1,true],0,[9,0,0,false],[23,-11,0,true,23,0,0,false],[9,0,0,false],0,0,0,0,0,0,0,0,0,[9,1,1,true,19,1,1,true,32,1,1,true,9,-5,7,true,23,-5,11,true,20,-15,8,true],[12,1,1,true,26,1,1,true,53,1,1,true,39,-5,-20,true,22,-14,66,false,2,-15,8,true,22,-15,6,true,37,-15,19,true],[9,4,6,false,20,4,6,false,31,4,6,false,3,-6,-4,true,13,-6,-4,true,23,-6,-4,true],[13,4,6,false,24,4,6,false,81,4,6,false,5,-6,-3,true,5,-5,6,true,19,-6,-7,true,19,-5,4,true,33,-15,22,true,37,-15,22,true,41,-15,22,true,45,-15,22,true,49,-15,22,true,53,-15,22,true,57,-15,22,true,61,-15,22,true,65,-15,22,true,69,-15,22,true,73,-15,22,true,77,-15,22,true],[9,7,1,true,17,7,1,true,32,7,1,true,47,7,1,true,52,-5,7,true,57,7,1,true,72,7,1,true,19,-15,8,true],[6,-13,0,false,12,-13,0,false,18,-12,0,false,24,-12,0,false,2,-15,19,true,8,-15,19,true,14,-15,19,true,20,-15,19,true]];
      _root["char" + clipID].quickCombo = [[8,20,10,18,20,20],0,[8,22,10,19,22,21],0,[8,24,10,16,24,18],[]];
      _root["char" + clipID].fierceCombo = [0,[11,21,13,25,21,27],0,[12,23,14,23,23,25],[46,24,48,56,24,58],[]];
      _root["char" + clipID].hitFrames = [[[4,3,6,2,-10,100,"swordHit"],[13,3,8,5,-30,100,"swordHit"],[24,3,12,14,-8]],[[4,5,9,2,-16],[22,10,17,2,0],[39,6,15,16,-8]],[[4,3,7,1,-4],[14,4,11,1,-4],[24,4,15,1,-4,100,"swordHit"]],[[5,6,12,1,-5],[19,5,12,0,-10],[33,2,2,2,-2],[37,2,2,2,-2],[41,2,2,2,-2],[45,2,2,2,-2],[49,2,2,2,-2],[53,2,2,2,-2],[57,2,2,2,-2],[61,2,2,2,-2],[65,2,2,2,-2],[69,2,2,2,-2],[73,2,2,2,-2],[77,2,2,2,-2]],[[3,2,6,2,-6,100,"swordHit"],[12,3,11,2,-10],[22,6,16,8,-10],[41,10,8,-16,-16,100,"hit1"],[52,3,18,0,-13,100,"hit2"],[64,3,20,18,-9,100,"hit3"]],[]];
   }
   else if(charID > 10)
   {
      _root.loadCharacterB(charID,clipID,human);
   }
   else
   {
      _root["char" + clipID].transformTime = 200 + random(150);
      this.col.setTransform({rb:-50,gb:-50,bb:-50});
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 13;
      _root["char" + clipID].proSF = 0;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 0;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = 0;
      _root["char" + clipID].impactOffsetY = -30;
      _root["char" + clipID].moveSpeed = 8;
      _root["char" + clipID].jumpSpeed = 15;
      _root["char" + clipID].shieldSoftness = 3;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 380;
         _root["char" + clipID].maxhp = 380;
      }
      _root["char" + clipID].frameActions = [0,0,0,[3,4,1,true],0,[6,0,0,false],[6,1,1,true],0,[4,0,0,false],[40,-11,0,true,40,0,0,false,2,-15,50,true],[4,0,0,false],0,0,0,0,0,0,0,0,0,[16,1,1,true,29,1,1,true,21,-15,53,true],[22,1,1,true,38,1,1,true,27,-15,53,true,28,-15,21,true],[10,4,1,true],[16,4,1,true],[12,7,1,true,41,7,1,true,14,-7,15,false,17,-7,12,false,21,-7,7,false,25,-7,7,false,29,-7,7,false,33,-7,7,false,37,-7,7,false,16,-15,13,true],[1,21,1,true,2,21,1,true]];
      _root["char" + clipID].quickCombo = [[15,20,17],0,0,0,0];
      _root["char" + clipID].fierceCombo = [0,[21,21,23],0,0,0,[]];
      _root["char" + clipID].hitFrames = [[[7,8,13,0,-30],[23,3,11,15,-10]],[[8,6,15,2,-30],[15,4,12,2,20],[30,10,24,15,-20]],[[7,3,13,5,4]],[[10,2,18,9,4]],[[8,3,13,2,0],[17,5,8,8,-5],[21,3,5,8,-5],[25,3,5,8,-5],[29,3,5,8,-5],[33,3,5,8,-5],[37,3,5,8,-5]],[]];
   }
   if(!_root["char" + clipID].heavy > 0)
   {
      _root["char" + clipID]._xscale = _root["char" + clipID].nativeXScale * (Math.abs(_root["char" + clipID]._xscale) / _root["char" + clipID]._xscale);
      _root["char" + clipID]._yscale = _root["char" + clipID].nativeYScale;
   }
   _root["char" + clipID].jumpSpeed += localGravityBoost;
   _root["char" + clipID].firstLoad = false;
   setFactors(clipID,100);
}
function loadCharacterB(charID, clipID, human)
{
   if(charID == 11)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 41;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 6;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = 0;
      _root["char" + clipID].impactOffsetY = -30;
      _root["char" + clipID].moveSpeed = 5;
      _root["char" + clipID].jumpSpeed = 16;
      _root["char" + clipID].shieldSoftness = 4;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 350;
         _root["char" + clipID].maxhp = 350;
      }
      _root["char" + clipID].idealDistance = 70;
      _root["char" + clipID].frameActions = [0,0,0,[4,4,1,true],[12,0,0,false],[5,0,0,false,10,0,0,false],[6,1,1,true],[5,0,0,false],[7,0,0,false],[2,-5,-10,true,26,-11,0,true,26,0,0,false],[10,0,0,false],0,0,0,0,0,0,0,0,0,[10,1,1,true,19,1,1,true,31,1,1,true,40,1,1,true,2,-5,5,true,24,-15,12,true,36,-15,12,true],[15,1,1,true,42,1,1,true,63,1,1,true,8,-15,12,true,11,-15,12,true,25,-15,12,true,29,-15,12,true,48,-15,12,true,51,-15,12,true,54,-15,12,true,57,-15,12,true,60,-15,12,true],[8,4,12,false,23,4,12,false,45,4,12,false,53,4,12,false,3,-5,4,true,3,-6,-4,true,26,-6,-7,true,18,-15,12,true,36,-15,12,true,39,-15,12,true],[12,4,6,false,25,4,6,false,49,4,6,false,28,-6,-7,true,9,-15,12,true,20,-15,12,true,22,-15,12,true,28,-15,12,true,32,-15,12,true,34,-15,12,true,36,-15,12,true,38,-15,12,true,40,-15,12,true,42,-15,12,true,44,-15,12,true,46,-15,12,true],[7,7,1,true,19,7,1,true,31,7,1,true,40,7,1,true,55,7,1,true,77,7,1,true,88,7,1,true,103,7,1,true,79,-5,-9,true,18,-15,12,true,36,-15,12,true,39,-15,12,true,11,-15,12,true,24,-15,12,true,36,-15,12,true,47,-15,12,true,50,-15,12,true,63,-15,12,true,66,-15,12,true,80,-15,12,true,84,-15,12,true,93,-15,12,true,101,-15,12,true],[5,-13,0,false,14,-13,0,false,2,-15,12,true,10,-15,12,true]];
      _root["char" + clipID].quickCombo = [[9,20,11,18,20,20,30,20,32],0,[7,22,9,22,22,24,42,22,36],0,[6,24,8,18,24,20,30,24,32],[]];
      _root["char" + clipID].fierceCombo = [0,[14,21,16,41,21,43],0,[11,23,13,24,23,26,48,23,34],[54,24,56,76,24,78,87,24,89,102,24,89],[]];
      _root["char" + clipID].hitFrames = [[[3,3,5,2,0,100,"hit2"],[12,5,7,2,-30,100,"hit3"],[24,5,10,4,0,100,"hit1"],[36,5,10,4,-8,100,"hit1"]],[[8,2,6,2,0,100,"hit1"],[11,4,6,2,0,100,"hit1"],[25,2,9,3,0,100,"hit1"],[29,4,9,3,0,100,"hit1"],[48,2,3,2,-2],[51,2,3,2,-2],[54,2,3,2,-2],[57,2,3,2,-2],[60,2,3,2,-2]],[[4,5,6,6,-4],[18,6,11,2,-2],[27,7,6,9,-3],[36,2,6,1,-4],[39,2,6,1,-4]],[[9,6,10,3,-6],[20,1,8,3,-5],[22,5,8,4,-4],[28,5,11,2,-2],[32,1,2,0,0],[34,1,2,0,0],[36,1,2,0,0],[38,1,2,0,0],[40,1,2,0,0],[42,1,2,0,0],[44,1,2,0,0],[46,1,2,0,0]],[[3,4,4,0,-22],[11,5,6,5,-30],[12,5,7,-4,0],[24,4,8,-3,0],[25,4,8,3,0],[36,4,9,-4,-3],[37,4,9,4,-3],[47,1,6,-3,0],[48,5,10,3,0],[50,1,6,-3,0],[51,5,10,3,0],[63,1,7,-3,0],[64,5,11,3,0],[66,1,7,-3,0],[67,5,11,3,0],[80,2,8,-4,0],[84,5,8,-1,0],[93,4,9,0,-2],[101,4,9,0,-2]],[]];
   }
   else if(charID == 13)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 50;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 0;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = 0;
      _root["char" + clipID].impactOffsetY = -30;
      _root["char" + clipID].moveSpeed = 7;
      _root["char" + clipID].jumpSpeed = 17;
      _root["char" + clipID].shieldSoftness = 2;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 360;
         _root["char" + clipID].maxhp = 360;
      }
      _root["char" + clipID].idealDistance = 70;
      _root["char" + clipID].frameActions = [0,0,0,[5,4,1,true],[10,4,3,true],[3,0,0,false],[7,1,1,true],0,[5,0,0,false],[93,-11,0,true,93,0,0,false],[5,0,0,false],0,0,0,0,0,0,0,0,0,[8,1,1,true,15,1,1,true,22,1,1,true,42,1,1,true,27,-5,12,true],[23,1,1,true,38,1,1,true,72,1,1,true,25,-5,4,true,40,-5,18,true],[8,4,3,true,25,4,3,true],[39,4,3,true,57,23,46,true,6,-6,-3,true,8,-6,-3,true,10,-6,-3,true,12,-6,-3,true,14,-6,-3,true,17,-5,7,true],[12,7,1,true,23,7,1,true,36,7,1,true,48,-6,-10,true,48,-5,5,true,48,-10,-5,true,48,23,40,true,63,7,1,true,86,7,1,true],[25,1,1,true]];
      _root["char" + clipID].quickCombo = [[7,20,9,14,20,16,21,20,23],0,[7,22,9,24,22,3],0,[11,24,13,22,24,24,35,24,37],[]];
      _root["char" + clipID].fierceCombo = [0,[22,21,24,37,21,39],0,[26,23,17,57,23,40],[62,24,64],[]];
      _root["char" + clipID].hitFrames = [[[3,3,5,1,0,100,"hit1"],[10,5,8,1,0,100,"hit1"],[18,5,12,2,-5,100,"hit1"],[27,8,19,18,-7,100,"hit2"]],[[10,7,9,3,0],[14,7,5,0,0],[25,13,13,1,0],[44,9,25,6,-14]],[[4,5,12,3,-3],[17,5,15,3,-3]],[[17,1,5,-1,1],[19,1,5,-2,1],[21,1,5,-1,1],[24,1,4,-2,1],[27,1,5,-1,1],[41,3,6,0,0],[44,2,3,0,0],[47,3,3,0,0],[50,2,4,0,0],[53,2,4,0,0],[56,2,4,0,0]],[[5,4,5,0,0],[15,6,7,0,-3],[27,2,10,2,-1],[30,1,2,2,-1],[33,7,2,2,-1],[46,10,2,3,-25],[54,7,12,5,-25],[68,4,19,3,-5]],[]];
   }
   else if(charID == 12)
   {
      _root["char" + clipID].cqStart = 1;
      _root["char" + clipID].cfStart = 41;
      _root["char" + clipID].proSF = 1;
      _root["char" + clipID].proSU = 0;
      _root["char" + clipID].proJD = 0;
      _root["char" + clipID].proJF = 6;
      _root["char" + clipID].proJU = 0;
      _root["char" + clipID].impactOffsetX = 0;
      _root["char" + clipID].impactOffsetY = -30;
      _root["char" + clipID].moveSpeed = 5;
      _root["char" + clipID].jumpSpeed = 16;
      _root["char" + clipID].shieldSoftness = 5;
      if(_root["char" + clipID].firstLoad)
      {
         _root["char" + clipID].hp = 40;
         _root["char" + clipID].maxhp = 40;
      }
      _root["char" + clipID].idealDistance = 70;
      _root["char" + clipID].frameActions = [0,0,0,[4,4,1,true],[12,0,0,false],[3,0,0,false],[6,1,1,true],[5,0,0,false],[7,0,0,false],[2,-5,-10,true,26,-11,0,true,26,0,0,false],[10,0,0,false],0,0,0,0,0,0,0,0,0,[10,1,1,true,19,1,1,true,31,1,1,true,40,1,1,true,2,-5,5,true,24,-15,12,true,36,-15,12,true],[15,1,1,true,42,1,1,true,63,1,1,true,8,-15,12,true,11,-15,12,true,25,-15,12,true,29,-15,12,true,48,-15,12,true,51,-15,12,true,54,-15,12,true,57,-15,12,true,60,-15,12,true],[8,4,12,false,23,4,12,false,45,4,12,false,53,4,12,false,3,-5,4,true,3,-6,-4,true,26,-6,-7,true,18,-15,12,true,36,-15,12,true,39,-15,12,true],[12,4,6,false,25,4,6,false,49,4,6,false,28,-6,-7,true,9,-15,12,true,20,-15,12,true,22,-15,12,true,28,-15,12,true,32,-15,12,true,34,-15,12,true,36,-15,12,true,38,-15,12,true,40,-15,12,true,42,-15,12,true,44,-15,12,true,46,-15,12,true],[7,7,1,true,19,7,1,true,31,7,1,true,40,7,1,true,55,7,1,true,77,7,1,true,88,7,1,true,103,7,1,true,79,-5,-9,true,18,-15,12,true,36,-15,12,true,39,-15,12,true,11,-15,12,true,24,-15,12,true,36,-15,12,true,47,-15,12,true,50,-15,12,true,63,-15,12,true,66,-15,12,true,80,-15,12,true,84,-15,12,true,93,-15,12,true,101,-15,12,true],[5,-13,0,false,14,-13,0,false,2,-15,12,true,10,-15,12,true]];
      _root["char" + clipID].quickCombo = [[9,20,11,18,20,20,30,20,32],0,[7,22,9,22,22,24,42,22,36],0,[6,24,8,18,24,20,30,24,32],[]];
      _root["char" + clipID].fierceCombo = [0,[14,21,16,41,21,43],0,[11,23,13,24,23,26,48,23,34],[54,24,56,76,24,78,87,24,89,102,24,89],[]];
      _root["char" + clipID].hitFrames = [[[3,3,2,2,0,100,"hit2"],[12,5,3,2,-30,100,"hit3"],[24,5,5,4,0,100,"hit1"],[36,5,5,4,-8,100,"hit1"]],[[8,2,3,2,0,100,"hit1"],[11,4,3,2,0,100,"hit1"],[25,2,4,3,0,100,"hit1"],[29,4,4,3,0,100,"hit1"],[48,2,1,2,-2],[51,2,1,2,-2],[54,2,1,2,-2],[57,2,1,2,-2],[60,2,1,2,-2]],[[4,5,3,6,-4],[18,6,5,2,-2],[27,7,3,9,-3],[36,2,3,1,-4],[39,2,3,1,-4]],[[9,6,5,3,-6],[20,1,4,3,-5],[22,5,4,4,-4],[28,5,5,2,-2],[32,1,1,0,0],[34,1,1,0,0],[36,1,1,0,0],[38,1,1,0,0],[40,1,1,0,0],[42,1,1,0,0],[44,1,1,0,0],[46,1,1,0,0]],[[3,4,2,0,-22],[11,5,3,5,-30],[12,5,3,-4,0],[24,4,4,-3,0],[25,4,4,3,0],[36,4,4,-4,-3],[37,4,4,4,-3],[47,1,3,-3,0],[48,5,5,3,0],[50,1,3,-3,0],[51,5,5,3,0],[63,1,3,-3,0],[64,5,5,3,0],[66,1,3,-3,0],[67,5,5,3,0],[80,2,4,-4,0],[84,5,4,-1,0],[93,4,4,0,-2],[101,4,4,0,-2]],[]];
   }
}
function comboCounterParticle()
{
   if(this.wait == undefined)
   {
      this.wait = 20;
      this.forcedYSpeed = -10;
   }
   this.wait--;
   if(this.wait < 0)
   {
      this.forcedYSpeed += 2;
      this._y += this.forcedYSpeed;
   }
   if(this.wait <= -10)
   {
      this._alpha -= 10;
   }
   if(this._alpha <= 10)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
   }
}
function setComboCounter(comboid, camt)
{
   if(camt > 99)
   {
      return undefined;
   }
   camt = Math.ceil(camt);
   _root["part" + comboid].digit1.gotoAndStop(camt % 10 + 1);
   if(camt < 10)
   {
      _root["part" + comboid].digit2.gotoAndStop(11);
   }
   else
   {
      _root["part" + comboid].digit2.gotoAndStop(Math.floor(camt / 10) + 1);
   }
   _root["part" + comboid]._xscale = 100 + camt;
   _root["part" + comboid]._yscale = 100 + camt * 1.4;
}
function lobbedSpiderParticle()
{
   this.forcedYS += 2;
   this._y += this.forcedYS;
   this._x += this.forcedXS;
   this.lob = 1;
   while(this.lob <= _root.numSegs)
   {
      if(this.forcedYS > 0 && _root["seg" + this.lob].hitTest(this._x,this._y,true) && !_root["seg" + this.lob].hitTest(this._x,this._y - this.forcedYS - 3,true))
      {
         this.lunge = 1;
         while(this.lunge <= _root.numChars)
         {
            if(_root["char" + this.owner].team != _root["char" + this.lunge].team && _root["char" + this.lunge]._y < this._y + 65)
            {
               _root.createPart(43,this._x,this._y,_root.signOf(_root["char" + this.lunge]._x - this._x) * 100,0,0,_root.lungingSpiderParticle);
               _root["part" + _root.recentPart].owner = this.owner;
               _root["part" + _root.recentPart]._rotation = 0;
               _root["part" + _root.recentPart].forcedYS = - random(11) - 10;
               _root["part" + _root.recentPart].forcedXS = _root.signOf(_root["char" + this.lunge]._x - this._x) * 15;
               _root.playSoundOnce("whoosh","miss1");
               _root.removePart(this.arrayID);
               this.removeMovieClip();
               _root.deleteMe("part" + this.id);
               this.behave = undefined;
               return undefined;
            }
            this.lunge++;
         }
      }
      this.lob++;
   }
}
function lungingSpiderParticle()
{
   if(this.hasHit == undefined)
   {
      this.hasHit = false;
   }
   this.forcedYS += 2;
   this._y += this.forcedYS;
   this._x += this.forcedXS;
   if(this.hasHit)
   {
      return undefined;
   }
   this.lunge = 1;
   while(this.lunge <= _root.numChars)
   {
      if(_root["char" + this.owner].team != _root["char" + this.lunge].team && _root["char" + this.lunge].hitTest(this))
      {
         _root.playSoundOnce("smack","hit1");
         _root.takeHit(this.lunge,16,this._xscale / 20,this.forcedYS / 3,10);
         this.hasHit = true;
      }
      this.lunge++;
   }
}
function landMineParticle()
{
   if(this.countdown == undefined)
   {
      this.countdown = 50;
   }
   if(!_root.paused && this._currentframe % 2 == 0)
   {
      this.countdown--;
      if(this.countdown % 20 == 0)
      {
         _root.playSoundOnce("beep","beepSound");
      }
      this.det = 1;
      while(this.det <= _root.numChars)
      {
         if(this.countdown <= 0 || _root["char" + this.det].team != _root["char" + this.owner].team && this.hitTest(_root["char" + this.det]) && this._currentframe < 6)
         {
            trace(this.det + " ~~~ " + this.owner + " ~~~ " + _root["char" + this.owner].team);
            _root.playSoundOnce("explosion","exploSound");
            _root.createPart(3,this._x,this._y,40,0,0,_root.explosionParticle);
            _root.removePart(this.arrayID);
            this.removeMovieClip();
            _root.deleteMe("part" + this.id);
            this.behave = undefined;
            return undefined;
         }
         this.det++;
      }
   }
}
function explosionParticle()
{
   if(this._currentframe == 3)
   {
      this.ilm = 1;
      while(this.ilm <= _root.numChars)
      {
         if(this.hitTest(_root["char" + this.ilm]))
         {
            _root.takeHit(this.ilm,20,_root.signOf(this._x - _root["char" + this.ilm]._x) * 8,-10,8);
         }
         this.ilm++;
      }
   }
   if(this._currentframe >= this._totalframes)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
   }
}
function floatParticle()
{
   if(!_root.paused)
   {
      this.ySpeed /= 1.8;
      this.xSpeed /= 2.2;
      this._x += this.xSpeed;
      this._y += this.ySpeed;
   }
   if(this._currentframe >= this._totalframes)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
      trace("SHIT!");
   }
}
function orbiterParticle()
{
   if(!_root.paused)
   {
      if(this.countdown == undefined)
      {
         this.countdown = 0;
      }
      this.countdown++;
      if(this._currentframe >= this._totalframes || this.countdown > 170)
      {
         _root.removePart(this.arrayID);
         this.removeMovieClip();
         _root.deleteMe("part" + this.id);
      }
      else if(this._currentframe == 7)
      {
         this.gotoAndPlay(1);
      }
      else if(this._currentframe <= 7)
      {
         this.orbit = 1;
         while(this.orbit <= _root.numChars)
         {
            if(_root["char" + this.owner].team != _root["char" + this.orbit].team && this.hitTest(_root["char" + this.orbit]) && _root["char" + this.orbit].hp > 0)
            {
               _root.playSoundOnce("explosion","orbiterExploSound");
               _root.takeHit(this.orbit,15,_root.signOf(_root["char" + this.owner]._x - _root["char" + this.orbit]._x) * 8,-4,4);
               this.gotoAndPlay(7);
               this._xscale = 100;
               this._yscale = 100;
            }
            this.orbit++;
         }
         this._rotation += 15;
         this._x = _root["char" + this.owner]._x;
         this._y = _root["char" + this.owner]._y - 40;
      }
   }
}
function compactorParticle()
{
   if(this._currentframe == 5)
   {
      this.chs = 1;
      while(this.chs <= _root.numChars)
      {
         if(this.hitTest(_root["char" + this.chs]._x,_root["char" + this.chs]._y,true))
         {
            if(_root["char" + this.chs]._visible && _root["char" + this.chs].team != _root.char1.team)
            {
               _root.pancakes++;
               if(_root.pancakes >= 2 && !_root.preserveData.pancakeMedal)
               {
                  unlockMedal("People Pancakes");
                  _root.preserveData.pancakeMedal = true;
               }
            }
            _root["char" + this.chs]._visible = false;
            _root["char" + this.chs]._x = 200;
            _root["char" + this.chs]._y = 100;
            _root["char" + this.chs].hp = 0;
            _root.createPart(27,285,400,-100,-2,2,_root.playOnceParticle);
            _root.createPart(27,369,400,100,2,-2,_root.playOnceParticle);
         }
         this.chs++;
      }
   }
}
function playOnceParticle()
{
   if(this._currentframe >= this._totalframes)
   {
      this._visible = false;
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
   }
}
function followPlayOnceParticle()
{
   if(this._currentframe >= this._totalframes)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
   }
   else
   {
      this._x = _root["char" + this.owner]._x;
      this._y = _root["char" + this.owner]._y - 40;
   }
}
function columnizerParticle()
{
   this.cz = 1;
   while(this.cz <= _root.numChars)
   {
      if(_root.globalCounter % 4 == 0)
      {
         if(this.hitTest(_root["char" + this.cz]._x,_root["char" + this.cz]._y,true))
         {
            _root["char" + this.cz].xSpeed /= 5;
         }
      }
      if(_root.nbg.flipflap.hitTest(_root["char" + this.cz]._x,_root["char" + this.cz]._y + 20 + _root["char" + this.cz].ySpeed * 3,true) && _root["char" + this.cz].ySpeed < -5 && (_root.nbg.flipflap._currentframe == 1 || _root.nbg.flipflap._currentframe >= _root.nbg.flipflap._totalframes - 1))
      {
         _root.nbg.flipflap.gotoAndPlay(2);
      }
      this.cz++;
   }
}
function pagodaHelperParticle()
{
   if(_root.globalCounter % 3 == 0)
   {
      this.cz = 1;
      while(this.cz <= _root.numChars)
      {
         if(this.hitTest(_root["char" + this.cz]._x,_root["char" + this.cz]._y,true))
         {
            if(_root["char" + this.cz]._x < 35)
            {
               _root["char" + this.cz].xSpeed = -4;
            }
            else
            {
               _root["char" + this.cz].ySpeed = Math.abs(_root["char" + this.cz].ySpeed);
            }
         }
         if(_root.seg1.hitTest(_root["char" + this.cz]._x,_root["char" + this.cz]._y,true))
         {
            if(_root["char" + this.cz]._x < 50)
            {
               _root["char" + this.cz].xSpeed = Math.abs(_root["char" + this.cz].xSpeed) + 1;
            }
            else if(_root["char" + this.cz]._x > 622)
            {
               _root["char" + this.cz].xSpeed = - Math.abs(_root["char" + this.cz].xSpeed) - 1;
            }
         }
         this.cz++;
      }
   }
}
function storeHelperParticle()
{
   this.chb = 1;
   while(this.chb <= _root.numChars)
   {
      if(_root["char" + this.chb].charIn._currentframe == 4 && _root["char" + this.chb].ySpeed < - _root["char" + this.chb].jumpSpeed + 5 && _root["char" + this.chb]._x < 360 && _root["char" + this.chb]._y > 140)
      {
         _root["char" + this.chb].ySpeed -= 0.5;
      }
      this.chb++;
   }
}
function madnessHelper()
{
   mh = 1;
   while(mh <= _root.numChars)
   {
      if(_root["char" + mh]._y > 211 && _root["char" + mh]._y < 260)
      {
         _root["char" + mh].ySpeed = Math.abs(_root["char" + mh].ySpeed);
      }
      mh++;
   }
}
function pointValueParticle()
{
   if(this.forcedYSpeed == undefined)
   {
      this.forcedYSpeed = -10;
      this.rotSpeed = 120;
   }
   if(this._rotation < 358)
   {
      this._rotation += this.rotSpeed;
      this.rotSpeed /= 1.5;
   }
   this.forcedYSpeed++;
   this._y += this.forcedYSpeed;
   if(this._y > 500)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      trace("SHIT!");
      _root.deleteMe("part" + this.id);
   }
}
function randomExplosionsParticle()
{
   if(this.counter == undefined)
   {
      this.counter = 0;
      this.exploding = false;
   }
   this.counter++;
   if(this.counter > 200 && random(30) == 0)
   {
      this.exploding = true;
      this.counter = 0;
   }
   if(this.exploding && this.counter % 12 == 0)
   {
      _root.createPart(3,100 + random(450),135 + random(255),40,0,0,_root.explosionParticle);
      if(random(2) == 0)
      {
         this.exploding = false;
      }
   }
}
function trainingParticle()
{
   if(this.actionDelay == undefined)
   {
      this.actionDelay = 0;
   }
   if(this.hitTest(_root.char1))
   {
      this._alpha = 40;
   }
   else
   {
      this._alpha = 100;
   }
   this.actionDelay--;
   if(this.actionDelay >= 0)
   {
      this.col.setTransform({rb:this.actionDelay * 3,gb:this.actionDelay * 3,bb:this.actionDelay * 3});
      return undefined;
   }
   if(this.step == 1)
   {
      if(Key.isDown(32))
      {
         _root.nextTrainingStep();
         this.adviceText.text = "First, try running around. Use the left and right arrow keys (default) to run around the platform.";
         this.instructionText.text = "Run to both key points (default left and right arrow keys).";
         _root.nbg.jumpRings.jr2.onEnterFrame = function()
         {
            this.play();
         };
         _root.nbg.jumpRings.jr2._x = 486;
         _root.nbg.jumpRings.jr2._y = 385;
      }
   }
   else if(this.step == 2)
   {
      if(_root.nbg.jumpRings.jr2.hitTest(_root.char1._x,_root.char1._y,false) && _root.nbg.jumpRings.jr2._currentframe == 3)
      {
         _root.nextTrainingStep();
         _root.nbg.jumpRings.jr2._x = 122;
         _root.nbg.jumpRings.jr2._y = 385;
      }
   }
   else if(this.step == 3)
   {
      if(_root.nbg.jumpRings.jr2.hitTest(_root.char1._x,_root.char1._y,false) && _root.nbg.jumpRings.jr2._currentframe == 3)
      {
         _root.nextTrainingStep();
         _root.nbg.jumpRings.jr2._y = 800;
         this.adviceText.text = "Next, try jumping. If you tap the jump button (default up arrow), you\'ll make a short jump. If you hold it, you\'ll get a longer jump. Jumping will allow you to launch some juggling combos and reach higher areas.";
         this.instructionText.text = "Jump (default press or hold up arrow).";
      }
   }
   else if(this.step == 4)
   {
      if(_root.char1.ySpeed > 8 && _root.char1.dSeg == -1)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "Press the down arrow (default) to duck. Ducking will help you avoid attacks, and also allow you to throw some lower sweeping attacks.";
         this.instructionText.text = "Duck (default hold down arrow).";
      }
   }
   else if(this.step == 5)
   {
      if(_root.char1.charIn._currentframe == 7)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "Press the S key (default) while standing or running to throw a quick attack. Quick attacks value speed over power, so they\'re better for breaking an enemy\'s combo or getting the first strike.";
         this.instructionText.text = "Launch a quick attack (default S).";
      }
   }
   else if(this.step == 6)
   {
      if(_root.char1.charIn._currentframe == 20)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "Press the D key (default) while standing or running to throw a fierce attack. Fierce attacks are slower, but pack more damage.";
         this.instructionText.text = "Launch a fierce attack (default D).";
      }
   }
   else if(this.step == 7)
   {
      if(_root.char1.charIn._currentframe == 21)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "By releasing and repressing the attack button just before a move ends, you can create a combo attack. Try doing a fierce combo with this timing.";
         this.instructionText.text = "Do a 3-hit fierce combo (default D, D, D).";
      }
   }
   else if(this.step == 8)
   {
      if(_root.char1.charIn._currentframe == 21 && _root.char1.charIn.spriteIn._currentframe == 30)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "Nice! You can also do quick and fierce attacks and combos in the air. This is a great way to juggle your opponent. Try jumping and doing a quick attack in the air.";
         this.instructionText.text = "Do an aerial quick attack (default up arrow and press S).";
      }
   }
   else if(this.step == 9)
   {
      if(_root.char1.charIn._currentframe == 22)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "Your last moves are crouch attacks. These allow you to be on the offensive while keeping a low profile. Crouch attacks can be chained into combos just as well.";
         this.instructionText.text = "Do a crouching attack (default hold down arrow and press S or D).";
      }
   }
   else if(this.step == 10)
   {
      if(_root.char1.charIn._currentframe == 24)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "When you collect a projectile pickup, it will temporarily replace your fierce attack. Projectile attacks allow you to do damage from a safe distance. Try out Alloy\'s minigun.";
         this.instructionText.text = "Fire off a few rounds (default D key, with projectile pickup).";
         _root.char1.proPickup = 9999999;
      }
   }
   else if(this.step == 11)
   {
      if(_root.proIter >= 140)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "Since the best offense is always a good defense, you have the choice to block attacks. If you take enough hits on end while blocking, however, your shield will become ineffective.";
         this.instructionText.text = "Block (default A key)";
         _root.char1.proPickup = 0;
      }
   }
   else if(this.step == 12)
   {
      if(_root.char1.charIn._currentframe == 5)
      {
         _root.nextTrainingStep();
         this.adviceText.text = "The last thing we\'ll take a look at is your HUD. The colored bar on the top left is your health. Try to keep it above empty, eh?";
         this.instructionText.text = "Press SPACE to continue.";
      }
   }
   else if(this.step == 13)
   {
      if(Key.isDown(32))
      {
         _root.nextTrainingStep();
         this.adviceText.text = "The shield icon underneath your health bar shows your blocking stamina. Its redness shows how worn down your guard is. The shield turns black if your guard has been broken.";
         this.instructionText.text = "Press SPACE to continue.";
      }
   }
   else if(this.step == 14)
   {
      if(Key.isDown(32))
      {
         _root.nextTrainingStep();
         if(_root.preserveData.trainingCompleted)
         {
            this.adviceText.text = "Hope that was a good refresher. Particularly because you don\'t get the Grounds Gold bonus anytime after the first.";
            this.instructionText.text = "Press SPACE to quit the tutorial.";
         }
         else if(_root.preserveData.pname == "")
         {
            this.adviceText.text = "That\'s all you\'ll need to know for now. For completing this tutorial, you\'d normally earn a bonus of 100 Grounds Gold, but you\'ll need to create an account to start collecting.";
            this.instructionText.text = "Press SPACE to quit the tutorial. Create an account in the upper-right corner of the main menu.";
         }
         else
         {
            this.adviceText.text = "That\'s all you\'ll need to know for now. For completing this tutorial, you\'ve earned yourself 100 Grounds Gold, to be used in unlocking new features and content.";
            this.instructionText.text = "Press SPACE to quit the tutorial.";
            _root.preserveData.groundsGold += 100;
            _root.preserveData.trainingCompleted = true;
            _root.routineMedalCheck();
         }
      }
   }
   else if(this.step == 15)
   {
      if(Key.isDown(32))
      {
         _root.gotoAndStop(13);
      }
   }
}
function nextTrainingStep()
{
   if(_root.part100.actionDelay <= 0)
   {
      _root.part100.step++;
      _root.part100.actionDelay = 33;
      _root.preserveData.restartTraining = false;
   }
}
function healthDeclineParticle()
{
   if(_root.aCounter % 5 == 0)
   {
      _root.takeHit(1,1,0,0,0);
   }
}
function surviveTwoMinsParticle()
{
   if(_root.matchDuration >= 2858)
   {
      trace("FORCED WIN");
      _root.winningTeam = 1;
      _root.win(1);
   }
}
function randomMissilesParticle()
{
   if(_root.matchDuration % 500 == 0)
   {
      _root.playSoundOnce("explosion","mortarSound");
      this.rndMiss = 1;
      while(this.rndMiss <= 3)
      {
         _root.bg["miss" + this.rndMiss]._x = random(550) + 50;
         _root.bg["miss" + this.rndMiss]._y = 350;
         _root.bg["miss" + this.rndMiss].onEnterFrame = function()
         {
            this._y -= 6;
            if(this._y < -100)
            {
               this.onEnterFrame = null;
            }
         };
         this.rndMiss++;
      }
   }
   else if(_root.matchDuration > 150 && (_root.matchDuration - 120) % 500 == 0)
   {
      this.rndMiss = 1;
      while(this.rndMiss <= 3)
      {
         _root.createPro(4,_root.bg["miss" + this.rndMiss]._x,1,100,1,22);
         _root["pro" + (_root.proIter - 1)].owner = 0;
         this.rndMiss++;
      }
   }
}
function hallucinationParticle()
{
   if(!_root.paused)
   {
      if((_root.matchDuration - 1) % 400 == 0)
      {
         this.side = 42 + random(357);
         if(random(3) == 0)
         {
            _root.playSoundOnce("level","morphSound");
            if(this.side < 178)
            {
               _root.createPart(37,297,204,100,0,0,_root.handParticle);
            }
            else
            {
               _root.createPart(37,367,204,-100,0,0,_root.handParticle);
            }
         }
         else if(random(2) == 0)
         {
            _root.playSoundOnce("level","drawSword");
            _root.createPart(36,this.side,369,100,0,0,_root.spikesParticle);
         }
         else
         {
            _root.playSoundOnce("level","morphSound");
            if(this.side < 178)
            {
               _root.createPart(35,68,30,100,0,0,_root.faceParticle);
            }
            else
            {
               _root.createPart(35,595,30,-100,0,0,_root.faceParticle);
            }
         }
      }
   }
}
function faceParticle()
{
   if(this._currentframe == 11)
   {
      this.i = 1;
      while(this.i <= _root.numChars)
      {
         if(this.hitCore.hitTest(_root["char" + this.i]._x,_root["char" + this.i]._y,true))
         {
            _root.takeHit(this.i,3,0,0,13);
         }
         this.i++;
      }
   }
   if(this._currentframe >= this._totalframes)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
   }
}
function spikesParticle()
{
   if(this._currentframe == 5)
   {
      this.i = 1;
      while(this.i <= _root.numChars)
      {
         if(this.hitCore.hitTest(_root["char" + this.i]._x,_root["char" + this.i]._y,true))
         {
            _root.playSoundOnce("level","hit2");
            _root.takeHit(this.i,16,-10,0,5);
         }
         this.i++;
      }
   }
   if(this._currentframe >= this._totalframes)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
   }
}
function handParticle()
{
   if(this._currentframe == 5)
   {
      this.i = 1;
      while(this.i <= _root.numChars)
      {
         if(this.hitCore.hitTest(_root["char" + this.i]._x,_root["char" + this.i]._y,true))
         {
            _root.playSoundOnce("level","hit2");
            _root.takeHit(this.i,14,(- this._xscale) / 20,0,4);
         }
         this.i++;
      }
   }
   if(this._currentframe >= this._totalframes)
   {
      _root.removePart(this.arrayID);
      this.removeMovieClip();
      _root.deleteMe("part" + this.id);
   }
}
function comboWaitParticle()
{
   if(_root["char" + this.owner].curComboID != this.id)
   {
      trace("Fixing broken combo counter");
      this.behave = _root.comboCounterParticle;
   }
}
function jesusParticle()
{
   if(this._currentframe == 1)
   {
      this.stop();
      if(random(160) == 1)
      {
         this.gotoAndPlay(2);
      }
   }
   else if(this._currentframe == 51)
   {
      this.stop();
      if(_root.nbg.fallPiece._currentframe == _root.nbg.fallPiece._totalframes && random(120) == 1)
      {
         this.gotoAndPlay(52);
      }
      else if(random(240) == 1)
      {
         this.gotoAndPlay(2);
      }
   }
   if(this._currentframe == 36)
   {
      _root.createPro(10,524,73,100,-32,20);
      _root["pro" + (_root.proIter - 1)]._rotation = 180 - _root["pro" + (_root.proIter - 1)]._rotation;
      _root.playSoundOnce("bullet","bulletSound");
   }
   else if(this._currentframe == 68)
   {
      _root.createPro(10,573,309,100,-44,20);
      _root["pro" + (_root.proIter - 1)]._rotation = 180 - _root["pro" + (_root.proIter - 1)]._rotation;
      _root.playSoundOnce("bullet","bulletSound");
   }
}
function createPickup(sentDSeg, sentX, sentY)
{
   numPickups++;
   _root.attachMovie("pickup","pu" + numPickups,800 + numPickups);
   _root["pu" + numPickups]._x = sentX;
   _root["pu" + numPickups]._y = sentY;
   _root["pu" + numPickups].poss = [4,5,6,7,8,9,10,11,12,13];
   _root["pu" + numPickups].waitFactor = 1;
   _root["pu" + numPickups].standardWait = 50;
   _root["pu" + numPickups].timeWaited = 0;
   _root["pu" + numPickups].dSeg = sentDSeg;
}
function createSegs(segStart, segEnd)
{
   numSegs = segEnd - segStart + 1;
   dynamicCreate("seg","segs",numSegs,1,14000);
   lv = segStart;
   while(lv <= segEnd)
   {
      _root["seg" + (lv - segStart + 1)].gotoAndStop(lv);
      _root["seg" + (lv - segStart + 1)].soundType = "Normal";
      _root["seg" + (lv - segStart + 1)]._x = 33;
      _root["seg" + (lv - segStart + 1)]._y = 265.45;
      _root["seg" + (lv - segStart + 1)]._alpha = 0;
      lv++;
   }
}
function loadLevel(id)
{
   if(id > 0)
   {
      localGravityBoost = 0;
      _root.attachMovie("bg" + id,"nbg",-1);
      nbg.gotoAndStop(id);
      _root.arenaSelect = id;
      _root.playerPickups = 0;
   }
   if(id == 1)
   {
      if(_root.playMode == 4)
      {
         _root.preserveData.playSong(random(5) + 1);
      }
      else
      {
         _root.preserveData.playSong(5);
      }
      createPickup(3,336,183);
      if(_root.playMode == 4)
      {
         _root["pu" + numPickups].poss = [4,4,4,5,6,6,7,7,8,8,9,9,10,10,11,12,12,13,13];
      }
      else
      {
         _root["pu" + numPickups].poss = [4,4,5,6,7,8,9,10,11,12,13];
      }
      spawnPoints = [[],[55,190],[595,190],[194,355],[422,362],[336,150]];
      createSegs(1,4);
      _root.seg1.enX = 295;
      _root.seg1.enY = 378;
      _root.seg1.wid = 350;
      _root.seg2.enX = 60;
      _root.seg2.enY = 260;
      _root.seg2.wid = 100;
      _root.seg3.enX = 337;
      _root.seg3.enY = 180;
      _root.seg3.wid = 110;
      _root.seg4.enX = 600;
      _root.seg4.enY = 263;
      _root.seg4.wid = 100;
      segPoints = [0,[69,385,510,391],[8,246,75,265],[278,183,393,183],[583,272,642,254]];
      paths = [0,[0,1,2,[2,4],4],[0,1,2,3,[1,3]],[0,[1,2,4],2,3,4],[0,1,[1,3],3,4]];
      localGravityBoost = 3;
   }
   else if(id == 2)
   {
      _root.preserveData.playSong(5);
      createPickup(2,106,304);
      _root["pu" + numPickups].poss = [4,4,5,6,7,9,10,11,12,13];
      spawnPoints = [[],[158,182],[422,420],[508,189],[114,420]];
      createSegs(40,43);
      _root.seg1.enX = 273;
      _root.seg1.enY = 420;
      _root.seg1.wid = 650;
      _root.seg2.enX = 106;
      _root.seg2.enY = 304;
      _root.seg2.wid = 128;
      _root.seg3.enX = 158;
      _root.seg3.enY = 182;
      _root.seg3.wid = 253;
      _root.seg4.enX = 508;
      _root.seg4.enY = 189;
      _root.seg4.wid = 122;
      segPoints = [0,[0,420,650,420],[47,304,175,304],[29,182,282,182],[450,173,572,175]];
      paths = [0,[0,1,2,2,2],[0,1,2,3,3],[0,1,1,3,4],[0,1,1,3,4]];
      _root.seg4.behave = _root.blimpSeg;
      _root.seg4.onEnterFrame = _root.blimpOEF;
      _root.seg4.desiredY = 265;
      localGravityBoost = 2;
      _root.createPart(34,333.1,-60.3,100,0,0,null);
   }
   else if(id == 3)
   {
      _root.preserveData.playSong(1);
      createPickup(1,325,412);
      spawnPoints = [[],[74,274],[581,274],[325,190],[90,274]];
      createSegs(9,12);
      _root.seg1.enX = 325;
      _root.seg1.enY = 400;
      _root.seg1.wid = 600;
      _root.seg2.enX = 82;
      _root.seg2.enY = 274;
      _root.seg2.wid = 60;
      _root.seg3.enX = 335;
      _root.seg3.enY = 180;
      _root.seg3.wid = 285;
      _root.seg4.enX = 572;
      _root.seg4.enY = 274;
      _root.seg4.wid = 60;
      segPoints = [0,[60,340,590,340],[32,280,95,278],[167,192,478,192],[555,278,623,280]];
      paths = [0,[0,1,2,[2,4],4],[0,1,2,3,[1,3]],[0,[1,2,4],2,3,4],[0,1,[1,3],3,4]];
      seg1.behave = conveyorCentring;
      _root.createPart(9,327,312,100,0,0,_root.compactorParticle);
      _root.pancakes = 0;
   }
   else if(id == 4)
   {
      _root.preserveData.playSong(4);
      createPickup(1,330,438);
      spawnPoints = [[],[228,415],[432,415],[328,153],[170,152]];
      createSegs(13,17);
      _root.seg1.enX = 330;
      _root.seg1.enY = 434;
      _root.seg1.wid = 615;
      _root.seg2.enX = 102;
      _root.seg2.enY = 440;
      _root.seg2.wid = 40;
      _root.seg3.enX = 285;
      _root.seg3.enY = 154;
      _root.seg3.wid = 485;
      _root.seg4.enX = 630;
      _root.seg4.enY = 80;
      _root.seg4.wid = 45;
      _root.seg5.enX = 28;
      _root.seg5.enY = 419;
      _root.seg5.wid = 80;
      segPoints = [0,[127,407,659,422],[74,413,129,413],[41,148,528,148],[575,148,614,148],[-8,422,73,407]];
      paths = [0,[0,1,2,2,2,5],[0,1,2,2,2,5],[0,5,5,3,4,5],[0,1,1,3,4,[1,3]],[0,1,2,2,2,5]];
      seg2.behave = springBoardVertical;
      _root.createPart(10,327,145,100,0,0,NULL);
      _root.createPart(11,325,225,100,0,0,_root.columnizerParticle);
      localGravityBoost = -4;
   }
   else if(id == 5)
   {
      _root.preserveData.playSong(3);
      createPickup(2,149,142);
      _root.pu2.poss = [4,6,7,9,11,12,13];
      createPickup(1,573,409);
      pu2.waitFactor = 2;
      _root.pu2.poss = [4,5,6,10,12];
      spawnPoints = [[],[445,78],[460,367],[230,331],[149,142]];
      createSegs(18,21);
      _root.seg1.enX = 324;
      _root.seg1.enY = 385;
      _root.seg1.wid = 540;
      _root.seg2.enX = 149;
      _root.seg2.enY = 139;
      _root.seg2.wid = 235;
      _root.seg3.enX = 442;
      _root.seg3.enY = 86;
      _root.seg3.wid = 170;
      _root.seg4.enX = 148;
      _root.seg4.enY = 385;
      _root.seg4.wid = 70;
      segPoints = [0,[60,336,616,394],[38,170,268,170],[375,107,528,110],[123,381,184,381]];
      paths = [0,[0,1,4,4,4],[0,1,2,3,1],[0,1,2,3,1],[0,4,4,4,4]];
      seg3.behave = pagodaBranchSeg;
      seg3.soundType = "Earthen";
      seg1.behave = pagodaMain;
      seg1.soundType = "Earthen";
      _root.createPart(12,0,0,100,0,0,NULL);
      _root.createPart(14,20,20,100,0,0,pagodaHelperParticle);
      _root.createPart(15,345,68,100,0,0,NULL);
      localGravityBoost = -2;
   }
   else if(id == 6)
   {
      _root.preserveData.playSong(2);
      createPickup(2,560,188);
      spawnPoints = [[],[112,353],[265,346],[430,281],[549,363]];
      createSegs(22,23);
      _root.seg1.enX = 330;
      _root.seg1.enY = 334;
      _root.seg1.wid = 590;
      _root.seg2.enX = 421;
      _root.seg2.enY = 281;
      _root.seg2.wid = 70;
      _root.seg3.enX = 550;
      _root.seg3.enY = 280;
      _root.seg3.wid = 160;
      segPoints = [0,[24,358,583,369],[476,191,643,177]];
      paths = [0,[0,1,2],[0,1,2]];
      _root.createPart(17,-11,247,100,0,0,NULL);
      localGravityBoost = 3;
   }
   else if(id == 7)
   {
      _root.preserveData.playSong(3);
      createPickup(4,443,108);
      _root.pu1.poss = [4,4,5,6,7,8,9,11,12];
      spawnPoints = [[],[219,372],[471,372],[147,225],[591,267]];
      createSegs(24,28);
      _root.seg1.enX = 345;
      _root.seg1.enY = 368;
      _root.seg1.wid = 490;
      _root.seg2.enX = 153;
      _root.seg2.enY = 231;
      _root.seg2.wid = 195;
      _root.seg3.enX = 189;
      _root.seg3.enY = 108;
      _root.seg3.wid = 155;
      _root.seg4.enX = 446;
      _root.seg4.enY = 108;
      _root.seg4.wid = 155;
      _root.seg5.enX = 597;
      _root.seg5.enY = 281;
      _root.seg5.wid = 36;
      segPoints = [0,[65,372,552,372],[65,234,242,234],[124,108,264,108],[374,108,515,108],[576,283,613,283]];
      paths = [0,[0,1,2,2,2,5],[0,1,2,3,3,[1,3]],[0,1,2,3,4,[1,4]],[0,1,[1,3],3,4,5],[0,1,1,1,1,5]];
      _root.createPart(19,-35.5,482.5,100,0,0,_root.storeHelperParticle);
   }
   else if(id == 8)
   {
      _root.preserveData.playSong(1);
      createPickup(4,327,168);
      _root.pu1.poss = [4,4,5,6,7,8,9,11,12];
      spawnPoints = [[],[188,160],[86,363],[372,363],[589,363]];
      createSegs(29,32);
      _root.seg1.enX = 283;
      _root.seg1.enY = 363;
      _root.seg1.wid = 440;
      _root.seg2.enX = 600;
      _root.seg2.enY = 363;
      _root.seg2.wid = 49;
      _root.seg3.enX = 506;
      _root.seg3.enY = 282;
      _root.seg3.wid = 76;
      _root.seg4.enX = 265;
      _root.seg4.enY = 168;
      _root.seg4.wid = 235;
      segPoints = [0,[10,363,480,363],[565,363,614,363],[463,282,547,282],[133,168,391,168]];
      paths = [0,[0,1,2,3,3],[0,1,2,3,3],[0,1,2,3,4],[0,3,[2,3],3,4]];
      _root.createPart(22,329,380,100,0,0,null);
      if(_root.preserveData.mechanics == 1)
      {
         _root.part100.stop();
      }
      localGravityBoost = 3;
   }
   else if(id == 9)
   {
      _root.preserveData.playSong(2);
      createPickup(2,155,239);
      _root.pu1.poss = [4,4,5,6,7,8,9,10,11,12];
      _root.pu1.waitFactor = 2;
      _root.pu1.standardWait = 120;
      createPickup(4,570,103);
      _root.pu2.poss = [4,4,4,5,6,7,8,9,11,12];
      _root.pu2.waitFactor = 2;
      _root.pu2.standardWait = 70;
      spawnPoints = [[],[105,356],[573,95],[573,335],[278,214]];
      createSegs(34,39);
      _root.seg1.enX = 440;
      _root.seg1.enY = 387;
      _root.seg1.wid = 450;
      _root.seg2.enX = 145;
      _root.seg2.enY = 237;
      _root.seg2.wid = 339;
      _root.seg3.enX = 577;
      _root.seg3.enY = 222;
      _root.seg3.wid = 96;
      _root.seg4.enX = 572;
      _root.seg4.enY = 102;
      _root.seg4.wid = 112;
      _root.seg5.enX = 37;
      _root.seg5.enY = 324;
      _root.seg5.wid = 66;
      _root.seg6.enX = 584;
      _root.seg6.enY = 356;
      _root.seg6.wid = 103;
      segPoints = [0,[77,341,630,350],[0,244,345,210],[531,223,627,223],[514,103,626,103],[0,324,66,339],[540,361,643,360]];
      paths = [0,[0,1,5,6,[5,6],5,6],[0,1,2,1,4,1,1],[0,1,2,3,4,1,1],[0,[1,2],2,1,4,1,[1,2]],[0,1,2,1,2,5,1],[0,1,1,3,3,1,6]];
      _root.createPart(30,0,0,100,0,0,_root.randomMissilesParticle);
      localGravityBoost = 3;
   }
   else if(id == 10)
   {
      _root.preserveData.playSong(4);
      createPickup(1,324,408);
      _root.pu1.poss = [4,4,5,6,7,8,9,11,12];
      _root.pu1.waitFactor = 0.65;
      spawnPoints = [[],[100,403],[380,403],[520,403],[250,403]];
      createSegs(44,44);
      _root.seg1.enX = 322;
      _root.seg1.enY = 403;
      _root.seg1.wid = 650;
      segPoints = [0,[80,403,565,403]];
      paths = [0,[0,1]];
      _root.createPart(5,-50,-50,10,0,0,_root.hallucinationParticle);
      localGravityBoost = 3;
   }
   else if(id == 11)
   {
      _root.preserveData.playSong(0);
      spawnPoints = [[],[124,390],[517,390],[266,390],[390,390]];
      createSegs(33,33);
      _root.seg1.enX = 327;
      _root.seg1.enY = 396;
      _root.seg1.wid = 440;
      segPoints = [0,[80,396,572,396]];
      paths = [0,[0,1]];
      localGravityBoost = 4;
   }
   else if(id == 12)
   {
      _root.preserveData.playSong(2);
      createPickup(1,327,412);
      _root.pu1.poss = [4,4,4,5,6,7,8,9,10,11,13];
      spawnPoints = [[],[123,401],[274,134],[425,407],[580,134]];
      createSegs(45,49);
      _root.seg1.enX = 340;
      _root.seg1.enY = 412;
      _root.seg1.wid = 450;
      _root.seg2.enX = 522;
      _root.seg2.enY = 412;
      _root.seg2.wid = 150;
      _root.seg3.enX = 3;
      _root.seg3.enY = 412;
      _root.seg3.wid = 47;
      _root.seg4.enX = 32;
      _root.seg4.enY = 240;
      _root.seg4.wid = 65;
      _root.seg5.enX = 272;
      _root.seg5.enY = 178;
      _root.seg5.wid = 587;
      _root.seg3.behave = function()
      {
         this._x = 80;
         this._y = 164;
         this._xscale = Math.abs(this._xscale);
         this.ySpeed = -4;
         this.xSpeed = 12;
         this.cullInput = 30;
         this.dSeg = -1;
         if(this.AIcontrolled && this.ultDestText == "char" && _root["char" + this.ultDestID]._y > 218)
         {
            this.cullInput += 40 + random(40);
         }
      };
      _root.seg4.behave = function()
      {
         this._x = 10;
         this._y = 378;
         this._xscale = Math.abs(this._xscale);
         this.ySpeed = -5;
         this.xSpeed = 13;
         this.cullInput = 30;
         this.dSeg = -1;
         if(this.AIcontrolled && this.ultDestText == "char" && _root["char" + this.ultDestID]._y < 218)
         {
            this.cullInput += 40 + random(40);
         }
      };
      seg1.behave = function()
      {
         if(this._y < 155)
         {
            this._y -= 10;
            this.dSeg = -1;
            this.xSpeed = -10;
            this.ySpeed = -6;
            this.cullInput = 18;
         }
      };
      segPoints = [0,[26,412,476,412],[450,412,600,412],[-21,412,26,412],[6,178,71,178],[40,178,649,178]];
      paths = [0,[0,1,2,3,3,3],[0,1,2,3,3,3],[0,1,1,3,3,3],[0,4,4,4,4,5],[0,4,4,4,4,5]];
      _root.createPart(40,-10,59,100,0,0,_root.madnessHelper);
      _root.createPart(41,0,0,100,0,0,_root.jesusParticle);
      _root["part" + _root.recentPart].vend.stop();
      localGravity = -3;
   }
   else if(id == 0)
   {
      pu1.poss = new Array();
      pu2.poss = new Array();
      pu3.poss = new Array();
      pu4.poss = new Array();
      paths = new Array();
      segPoints = new Array();
      spawnPoints = new Array();
   }
}
function pauseAll()
{
   i = 1;
   while(i <= numChars)
   {
      _root["char" + i].charIn.spriteIn.stop();
      i++;
   }
   if(_root.char5)
   {
      _root.char5.charIn.spriteIn.stop();
   }
   for(i in parts)
   {
      _root["part" + parts[i]].stop();
   }
}
function unpauseAll()
{
   pauseMenu._visible = false;
   paused = false;
   pauseDelay = 6;
   pauseFor = 0;
   i = 1;
   while(i <= numChars)
   {
      if(_root["char" + i].curPlaying)
      {
         _root["char" + i].charIn.spriteIn.play();
      }
      i++;
   }
   if(_root.char5)
   {
      if(_root.char5.curPlaying)
      {
         _root.char5.charIn.spriteIn.play();
      }
   }
   for(i in parts)
   {
      _root["part" + parts[i]].play();
   }
}
function conveyorCentring()
{
   if(this._x < 305)
   {
      this.locomoteX(2.3);
   }
   else if(this._x > 345)
   {
      this.locomoteX(-2.3);
   }
}
function springBoardVertical()
{
   this.ySpeed = -38;
   this.xSpeed = 0;
   this._y -= 40;
   _root.playSoundOnce("launchLand","miss3");
}
function pagodaMain()
{
   if(Math.abs(this._x - 153) < 15)
   {
      _root.playSoundOnce("teleport","teleportSound");
      this._x = 455;
      this._y = 94;
      _root.createPart(13,149,334,100,0,0,_root.playOnceParticle);
      _root.createPart(5,459,34,100,2,-5,_root.playOnceParticle);
      _root.createPart(5,433,34,100,-2,-5,_root.playOnceParticle);
      _root.createPart(5,459,34,100,2,5,_root.playOnceParticle);
      _root.createPart(5,433,34,100,-2,5,_root.playOnceParticle);
      _root.createPart(5,463,34,100,6,0,_root.playOnceParticle);
      _root.createPart(5,429,34,100,-6,0,_root.playOnceParticle);
   }
   else if(this._x > 622)
   {
      this.xSpeed -= 15;
      this.ySpeed -= 9;
      this._x -= 15;
   }
}
function pagodaBranchSeg()
{
   if(this.charIn._currentframe == 2)
   {
      if(_root.aCounter % 6 == 0)
      {
         _root.playSoundOnce("branch","leaf" + (random(2) + 1));
      }
      _root.part102.branchIn.nextFrame();
   }
   else if(this.charIn._currentframe == 3)
   {
      _root.part102.branchIn.gotoAndPlay(1);
   }
}
function blimpSeg()
{
   if(_root.aCounter % 4 == 0)
   {
      _root.seg4.desiredY = 265;
      this.blimp = 1;
      while(this.blimp <= _root.numChars)
      {
         if(_root["char" + this.blimp].dSeg == 4)
         {
            _root.seg4.desiredY += 16;
         }
         this.blimp++;
      }
   }
}
function blimpOEF()
{
   if(!_root.paused)
   {
      if(this.ySpeed == undefined)
      {
         this.ySpeed = 0;
         _root.seg4.desiredY = 265;
      }
      trace(this.desiredY);
      if(this._y > this.desiredY && this.ySpeed > -2)
      {
         this.ySpeed -= 0.1;
      }
      else if(this._y < this.desiredY && this.ySpeed < 2)
      {
         this.ySpeed += 0.1;
      }
      this._y += this.ySpeed;
      this.blimp = 1;
      while(this.blimp <= _root.numChars)
      {
         if(_root["char" + this.blimp].dSeg == 4)
         {
            _root["char" + this.blimp]._y += this.ySpeed;
         }
         this.blimp++;
      }
      _root.part100._y = -60.3 + (this._y - 265);
   }
}
function loadMatch()
{
   if(_root.preserveData.mechanics == 1)
   {
      _quality = "LOW";
   }
   else if(_root.preserveData.mechanics == 2 || _root.preserveData.mechanics == 3 && _root.preserveData.enableCam)
   {
      _quality = "MEDIUM";
   }
   else if(_root.preserveData.mechanics == 3)
   {
      _quality = "HIGH";
   }
   numChars = 0;
   matchDuration = 0;
   winningTeam = 0;
   survivalKills = 0;
   recentSpawnChar = 1;
   loadLevel(0);
   loadLevel(arenaSelect);
   i = 1;
   while(i <= 4)
   {
      if(teamSelect[i] > 0)
      {
         loadCharacter(charSelect[i],i,_root.preserveData.numPlayers >= i);
      }
      i++;
   }
   i = 1;
   while(i <= 4)
   {
      if(teamSelect[i] > 0)
      {
         addToTeam(i,teamSelect[i]);
      }
      i++;
   }
   i = 1;
   while(i <= numChars)
   {
      _root.attachMovie("lifeBar","lb" + i,15000 + i);
      _root.attachMovie("blockStamina","bs" + i,15100 + i);
      _root["lb" + i].gotoAndStop(201);
      _root["lb" + i].head.gotoAndStop(_root["char" + i]._currentframe);
      _root["lb" + i].pummelBar.gotoAndStop(201);
      _root["bs" + i].stop();
      if(i == 1)
      {
         _root.lb1._x = 19;
         _root.lb1._y = 9;
         _root.bs1._x = 24;
         _root.bs1._y = 44;
      }
      else if(i == 2)
      {
         _root.lb2._x = 631;
         _root.lb2._y = 9;
         _root.lb2._xscale = -100;
         _root.bs2._x = 623;
         _root.bs2._y = 44;
      }
      else if(i == 3)
      {
         _root.lb3._x = 19;
         _root.lb3._y = 441;
         _root.bs3._x = 24;
         _root.bs3._y = 404;
      }
      else if(i == 4)
      {
         _root.lb4._x = 631;
         _root.lb4._y = 441;
         _root.lb4._xscale = -100;
         _root.bs4._x = 623;
         _root.bs4._y = 404;
      }
      _root["lb" + i].birthX = _root["lb" + i]._x;
      _root["lb" + i].birthY = _root["lb" + i]._y;
      _root["bs" + i].birthX = _root["bs" + i]._x;
      _root["bs" + i].birthY = _root["bs" + i]._y;
      i++;
   }
   if(_root.preserveData.playMode == 3)
   {
      if(_root.preserveData.challengeID == 1)
      {
         _root.char4.setState(1);
         _root.char4.setState(6);
         _root.char4.heavy = 99999;
         _root.char4.lockState = true;
         _root.char4.charIn.col.setTransform({rb:0,gb:0,bb:0});
         _root.char4.hp *= 3;
         _root.char4.maxhp *= 3;
         delete _root.char4.charIn.col;
      }
      else if(_root.preserveData.challengeID == 2)
      {
         _root.char2.hp *= 2;
         _root.char2.maxhp *= 2;
         _root.char3.hp *= 2;
         _root.char3.maxhp *= 2;
         _root.char4.hp *= 2;
         _root.char4.maxhp *= 2;
      }
      else if(_root.preserveData.challengeID == 3)
      {
         _root.createPart(5,-100,-49,-49,0,0,_root.healthDeclineParticle);
      }
      else if(_root.preserveData.challengeID == 4)
      {
         pfap = 1;
         while(pfap <= _root.numChars)
         {
            _root["char" + pfap].proPickup = 9999999;
            pfap++;
         }
         _root.pu1.poss = [8,8];
         delete pfap;
      }
      else if(_root.preserveData.challengeID == 5)
      {
         _root.createPart(5,-100,-49,-49,0,0,_root.randomExplosionsParticle);
      }
      else if(_root.preserveData.challengeID == 7)
      {
         _root.char2.hp /= 2;
         _root.char2.maxhp /= 2;
         _root.char3.hp /= 2;
         _root.char3.maxhp /= 2;
         _root.char1._xscale = 65;
         _root.char1._yscale = 65;
         _root.char1.nativeXScale = 65;
         _root.char1.nativeYScale = 65;
         _root.char1.moveSpeed /= 1.5;
      }
      else if(_root.preserveData.challengeID == 8)
      {
         _root.loadCharacter(5,5,false);
         _root.char5._x = _root.char2._x - 20;
         _root.char5._y = _root.char2._y - 20;
         _root.char5.charIn.col.setTransform({rb:50,gb:0,bb:0});
         _root.char5._alpha = 60;
         _root.char5.xSpeed = _root.signOf(_root.char2._xscale);
         _root.char5.ySpeed = -15;
         _root.char5.lifeline = 999999;
         _root.char5.team = _root.char2.team;
         _root.char5.opponents = new Array();
         _root.char5.opponents[0] = _root.char2.opponents[0];
         _root.char5.ultDestText = "char";
         _root.char5.ultDestID = _root.char2.opponents[0];
         _root.setFactors(5,35);
         _root.char5.agg = 100;
         _root.char5.intel = 10;
         _root.char5.fear = 0;
         _root.numChars--;
         _root.pu1.poss = [4,5,6,7,8,9,10,11,12];
      }
      else if(_root.preserveData.challengeID == 9)
      {
         _root.createPart(5,-100,-49,-49,0,0,_root.surviveTwoMinsParticle);
         _root.char2.setState(2);
         _root.char2.rageMode = 999999;
         _root.char2.hp *= 2;
         _root.char2.maxhp *= 2;
         _root.char3.setState(2);
         _root.char3.rageMode = 999999;
         _root.char3.hp *= 2;
         _root.char3.maxhp *= 2;
         _root.char4.setState(2);
         _root.char4.rageMode = 999999;
         _root.char4.hp *= 2;
         _root.char4.maxhp *= 2;
         _root.pu1.removeMovieClip();
         _root.pu2.removeMovieClip();
         _root.numPickups = 0;
      }
      else if(_root.preserveData.challengeID == 10)
      {
         _root.createPart(29,0,0,100,0,0,null);
      }
   }
   if(playMode == 1)
   {
      if(char2.team == char3.team)
      {
         _root.char2.setFactors(80);
         _root.char3.setFactors(80);
         _root.char2.maxhp = Math.ceil(_root.char2.maxhp / 1.2);
         _root.char2.hp = _root.char2.maxhp;
         _root.char3.maxhp = Math.ceil(_root.char3.maxhp / 1.2);
         _root.char3.hp = _root.char3.maxhp;
      }
   }
   if(char2.team == char4.team)
   {
      _root.char2.setFactors(60);
      _root.char3.setFactors(60);
      _root.char4.setFactors(60);
      _root.char2.maxhp = Math.ceil(_root.char2.maxhp / 1.2);
      _root.char2.hp = _root.char2.maxhp;
      _root.char3.maxhp = Math.ceil(_root.char3.maxhp / 1.2);
      _root.char3.hp = _root.char3.maxhp;
      _root.char4.maxhp = Math.ceil(_root.char4.maxhp / 1.4);
      _root.char4.hp = _root.char4.maxhp;
   }
   pauseMenu._visible = false;
   pauseFor = 50;
   _root.pauseAll();
}
function getRandomTip()
{
   allTips = new Array();
   allTips = ["If you intercept an enemy\'s fierce attack with a quick attack, it will deal more damage than usual.","There\'s no use fighting an enemy when they have an Invincibility or a Rage pickup. Flight beats fight.","Spend your Grounds Gold to unlock new content by visiting the Deposit section from the main menu.","If you hit the ground at a decent speed when using the Heavy pickup, all grounded enemies will fly into the air.","Every character has a balance of good and bad traits. Give them all a shot and you\'ll see the advantages of each.","Larger characters are slow, but pack a huge punch, so approach with caution.","Every level presents a different terrain strategy. Learn how to use each to your advantage.","Every character has their own unique projectile. Some are better than others, or handle differently. Try them all out.","Land mines can be a danger to the user as well. Make sure to leave them in an enemy\'s path, but not too close to you.","If you\'re facing two opponents at once, you\'ll probably have to move around a lot to avoid getting flanked.","When blocking, you only protect yourself from frontal attacks. You\'re still vulnerable from the other side.","Some characters are weak on the ground but whomp ass in the air. Find every character\'s strong attacks.","You can get a quick kill by luring enemies into the Junkyard\'s compactor, but be sure not to squish yourself.","The highest-damaging hits are usually at the end of a combo.","You can\'t block in the air, but you can parry an attack by holding the block button just before contact.","You can\'t block in the air, but you can parry an attack by holding the block button just before contact.","You can\'t block in the air, but you can parry an attack by holding the block button just before contact.","If you haven\'t cleared the training mode yet, I suggest that you do.","Grounds Gold earned in this game is seperate from and unrelated to Grounds Gold earned in your Newgrounds account.","Grounds Gold earned in this game is seperate from and unrelated to Grounds Gold earned in your Newgrounds account.","Don\'t like the control configuration? Set your own custom controls in the Options menu.","Game running slow? Try adjusting the settings in the Options menu. Lower the Mechanics and turn off the Action Cam.","Game running slow? Try adjusting the settings in the Options menu. Lower the Mechanics and turn off the Action Cam.","Game running slow? Try adjusting the settings in the Options menu. Lower the Mechanics and turn off the Action Cam.","Rage mode is not only a pickup - it can also be activated by launching a fierce attack after taking a brutal beating.","Rage mode is not only a pickup - it can also be activated by launching a fierce attack after taking a brutal beating.","If you\'ve never been to Newgrounds.com, you\'re probably new to the internet.","NegativeFLASH.com has some of the coolest games on all the internets.","NegativeFLASH.com has some of the coolest games on all the internets.","Visiting mindchamber.net will generally make you a better person.","Luis has a site too. It\'s brainwashstudios.com.","Tired of fumbling with knives and cutting boards? The Magic Bullet can make entire meals in just 1-2-3 steps.","Shaving your pubes makes your weiner look bigger."];
   return allTips[random(allTips.length)];
}
stop();
highMechanics = true;
pauseFor = 0;
medalTime = 0;
screenShake = 0;
numPickups = 0;
proIter = 100;
partIter = 100;
pauseDelay = 0;
paused = false;
proData = new Array();
pros = new Array();
pros = [];
partData = new Array();
parts = new Array();
parts = [];
customKeys = new Array();
teams = new Array();
_root.pauseMenu.swapDepths(23017);
_root.getReady.swapDepths(23016);
aCounter = 0;
onEnterFrame = function()
{
   if(_root.winningTeam <= 0 && !_root.paused)
   {
      matchDuration++;
   }
   if(aCounter >= 100)
   {
      aCounter = 0;
      this.cats = 1;
      while(this.cats <= _root.teams.length + 1)
      {
         if(_root.checkForWin(this.cats))
         {
            _root.win(this.cats);
         }
         this.cats++;
      }
   }
   if(pauseDelay > 0)
   {
      pauseDelay--;
   }
   if(pauseFor > 0)
   {
      pauseFor--;
   }
   kp = Key.isDown(112) || Key.isDown(80);
   if(!paused && (kp && pauseDelay <= 0 || pauseFor > 0))
   {
      if(pauseFor <= 0)
      {
         pauseMenu._visible = true;
         pauseMenu.gotoAndStop(1);
      }
      paused = true;
      pauseDelay = 14;
      pauseAll();
   }
   else if(kp && pauseDelay <= 0 && pauseFor <= 4 && pauseFor > 0)
   {
      pauseMenu._visible = true;
      pauseMenu.gotoAndStop(1);
      paused = true;
      pauseDelay = 14;
      pauseAll();
   }
   else if(paused && _root.winningTeam <= 0 && (kp && pauseDelay <= 0 && pauseMenu._visible || pauseFor <= 0 && !pauseMenu._visible && !battleReport))
   {
      _root.unpauseAll();
   }
   if((_root.preserveData.enableCam || _root._xscale != 100) && _root.playMode != 5)
   {
      _root.camZoom();
   }
   else if(_root.screenShake > 0)
   {
      _root._y = _root.screenShake % 10 - 5;
      _root.screenShake--;
   }
   else
   {
      _root._y = 0;
   }
   if(!paused)
   {
      if(_root.matchDuration > 100)
      {
         autoQual();
      }
      aCounter++;
      proi = 0;
      while(proi < pros.length)
      {
         if(_root["pro" + pros[proi]]._x > 800 || _root["pro" + pros[proi]]._x < -150 || _root["pro" + pros[proi]]._y < -150 && _root["pro" + pros[proi]].ySpeed < 0 || _root["pro" + pros[proi]]._y > 600 && _root["pro" + pros[proi]].ySpeed > 0)
         {
            _root["pro" + pros[proi]].removeMovieClip();
            pros.splice(proi,1);
         }
         else
         {
            if(_root["pro" + pros[proi]])
            {
               locomotePro(_root["pro" + pros[proi]].xSpeed,_root["pro" + pros[proi]].ySpeed,pros[proi],_root["pro" + pros[proi]].owner);
            }
            else
            {
               trace("Ghost bullet!");
            }
            proi++;
         }
      }
      _root.parti = 0;
      while(_root.parti < parts.length)
      {
         if(_root["part" + parts[_root.parti]]._x > 800 || _root["part" + parts[_root.parti]]._x < -150 || _root["part" + parts[_root.parti]]._y < -150 || _root["part" + parts[_root.parti]]._y > 600)
         {
            _root["part" + parts[_root.parti]].removeMovieClip();
            parts.splice(_root.parti,1);
         }
         else
         {
            _root.consistentPart = _root["part" + parts[_root.parti]];
            if(_root.consistentPart)
            {
               _root.consistentPart.ySpeed += _root["part" + parts[_root.parti]].gravity;
               _root.consistentPart.behave();
               if(_root.consistentPart)
               {
                  locomotePart(_root.consistentPart.xSpeed,_root.consistentPart.ySpeed,parts[_root.parti],_root.consistentPart.owner);
                  _root.parti++;
               }
            }
            else
            {
               parts.splice(_root.parti,1);
            }
         }
      }
      if(aCounter % 4 == 0)
      {
         pups = 1;
         while(pups <= _root.numPickups)
         {
            if(_root["pu" + pups]._currentframe == 1)
            {
               _root["pu" + pups].timeWaited++;
               if(_root["pu" + pups].timeWaited >= Math.floor(_root["pu" + pups].standardWait * _root["pu" + pups].waitFactor))
               {
                  _root["pu" + pups].gotoAndStop(2);
               }
            }
            else
            {
               plays = 1;
               while(plays <= numChars)
               {
                  if(_root["pu" + pups].hitTest(_root["char" + plays]._x,_root["char" + plays]._y,true) && _root["char" + plays].hp > 0)
                  {
                     if(plays == 1)
                     {
                        _root.playerPickups++;
                     }
                     else
                     {
                        _root.playerPickups = -999;
                     }
                     if(_root.playerPickups >= 6 && !_root.preserveData.hoarderMedal && _root.AICharacterExists())
                     {
                        _root.preserveData.hoarderMedal = true;
                        unlockMedal("Hoarder Patrol");
                     }
                     if(_root["pu" + pups]._currentframe == 5 && _root["char" + plays].hp < _root["char" + plays].maxhp)
                     {
                        _root["char" + plays].hp += 60;
                        _root["char" + plays].registerDamage();
                        _root["pu" + pups].gotoAndStop(3);
                        if(_root["char" + plays].hp > _root["char" + plays].maxhp)
                        {
                           _root["char" + plays].hp = _root["char" + plays].maxhp;
                        }
                     }
                     else if(_root["pu" + pups]._currentframe == 4)
                     {
                        _root["char" + plays].proPickup = 250;
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 6)
                     {
                        _root["char" + plays].setState(2);
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 7)
                     {
                        _root["char" + plays].setState(3);
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 8)
                     {
                        _root["char" + plays].landMine = 280;
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 9)
                     {
                        _root["char" + plays].setState(4);
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 10)
                     {
                        _root.playSoundOnce("lightning","lightningSound");
                        lightnin = 1;
                        while(lightnin <= _root.numChars)
                        {
                           if(plays != lightnin && _root["char" + plays].hp > 0)
                           {
                              _root.createPro(3,_root["char" + lightnin]._x,0,100,1,800);
                           }
                           lightnin++;
                        }
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 11)
                     {
                        _root["char" + plays].setState(5);
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 12)
                     {
                        _root["char" + plays].setState(6);
                        _root["pu" + pups].gotoAndStop(3);
                     }
                     else if(_root["pu" + pups]._currentframe == 13)
                     {
                        _root["pu" + pups].gotoAndStop(3);
                        _root.loadCharacter(_root["char" + plays]._currentframe,5,false);
                        _root.char5._x = _root["char" + plays]._x;
                        _root.char5._y = _root["char" + plays]._y - 20;
                        _root.char5.charIn.col.setTransform({rb:50,gb:0,bb:0});
                        _root.char5._alpha = 60;
                        _root.char5.xSpeed = _root.signOf(_root["char" + plays]._xscale) * 3;
                        _root.char5.ySpeed = -15;
                        _root.char5.lifeline = 500;
                        _root.char5.team = _root["char" + plays].team;
                        _root.char5.opponents = new Array();
                        _root.char5.opponents[0] = _root["char" + plays].opponents[0];
                        _root.char5.ultDestText = "char";
                        _root.char5.ultDestID = _root["char" + plays].opponents[0];
                        _root.setFactors(5,35);
                        _root.char5.agg = 100;
                        _root.char5.intel = 0;
                        _root.char5.fear = 0;
                        _root.numChars--;
                     }
                  }
                  plays++;
               }
            }
            pups++;
         }
      }
   }
};
trace("MORE INIT STUFF");
proData = [[],["fastBullet",1,1,0,2,7,0],["fastBullet",1,1,0,2,7,0],["fastBullet",45,0,20,6,4,4],["tankMissile",30,6,-10,8,3,3],["knives",7,6,-5,7,7,8],["hominidBlast",3,12,-8,4,27,24],["energyShot",3,4,-1,2,27,24],["fastBullet",11,18,-4,8,7,8],["fastBullet",4,3,-1,3,7,8],["fastBullet",15,5,-3,5,7,8],["fastBullet",3,2,0,5,7,8]];
partData = [[],["landMine",2,0],["orbiter",0,0],["explosion",0,0],["lightning",0,0],["shine",0,0],["redSparks",0,0],["bloodSpurt1",0,0],["sparks",0,0],["compactor",0,0],["castleFG",0,0],["columnizer",0,0],["pagodaFG",0,0],["warpIn",0,0],["pagodaHelper",0,0],["pagodaBranch",0,0],["pointValue",0,0],["schoolFG",0,0],["comboCounter",0,0],["storeFG",0,0],["trainingPanel",0,0],["pickup",0,0],["meatConveyor",0,0],["bigSparks",0,0],["blockSparks",0,0],["explosionTM",0,0],["smokeStomp",0,0],["bloodSpurt2",0,0],["convictChange",0,0],["flickeringLight",0,0],["tankFG",0,0],["bigExplosion",0,0],["hominidFlare",0,0],["shotgunFlare",0,0],["blimp",0,0],["cellFace",0,0],["cellSpikes",0,0],["cellHand",0,0],["jumpDust",0,0],["parrySpark",0,0],["madnessFG",0,0],["jesus",0,0],["lobbedSpider",0,0],["lungingSpider",0,0]];
trace("MAIN STARTER");
if(_root.playMode == 1)
{
   getReady.stop();
   loadStoryMatch();
}
else if(_root.playMode == 5)
{
   trace("INITIALIZE TRAINING");
   getReady.unloadMovie();
   _root.arenaSelect = 11;
   _root.charSelect = [0,1,0,0,0];
   _root.teamSelect = [0,1,0,0,0];
   loadMatch();
   trace("MATCH LOADED");
   _root.createPart(20,0,40,100,0,0,_root.trainingParticle);
   _root.part100.adviceText.text = "Welcome to the training room. Here you\'ll learn the basics of the game. The rest will be beat into you as you play. Press P at any time for the menu.";
   _root.part100.instructionText.text = "Instructions on how to proceed to the next step will appear here. Press spacebar when ready.";
   _root.part100.step = 1;
   _root.part100.col = new Color(_root.part100);
   _root.pu1.removeMovieClip();
   _root.pauseFor = 0;
   _root.paused = false;
   trace("BEGIN MATCH");
}
else
{
   loadMatch();
}
if(_url.indexOf("www") != -1)
{
   gotoAndStop(14);
}
