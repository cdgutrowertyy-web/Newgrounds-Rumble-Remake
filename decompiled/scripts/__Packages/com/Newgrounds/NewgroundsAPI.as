function §\x04\x05§()
{
   set("\x03",1568 % 511 * true);
   §§push("\x03");
   if("\x01")
   {
   }
   return eval(§§pop());
}
var §\x01§ = 527 + "\x04\x05"();
var _loc2_;
while(true)
{
   if(eval("\x01") == 562)
   {
      set("\x01",eval("\x01") + 134);
      §§push(true);
   }
   else if(eval("\x01") == 181)
   {
      set("\x01",eval("\x01") + 392);
      §§push(eval(§§pop()));
   }
   else if(eval("\x01") == 255)
   {
      set("\x01",eval("\x01") + 248);
      if(§§pop())
      {
         set("\x01",eval("\x01") - 138);
      }
   }
   else
   {
      if(eval("\x01") == 173)
      {
         set("\x01",eval("\x01") + 350);
         stop();
         var _temp_2 = chr(§§pop());
         stop();
         var _temp_1 = getTimer();
         stop();
         var _temp_3 = mbsubstring(§§pop(),_temp_2,_temp_1);
         stop();
         var _temp_4 = mbord(_temp_3);
         stop();
         stop();
         stop();
         var _temp_5 = delete §§pop()[_temp_4];
         stop();
         var _temp_6 = delete _temp_5;
         stop();
         var §§pop() = _temp_6;
         stop();
         var _temp_7 = §§pop()();
         stop();
         return _temp_7;
      }
      if(eval("\x01") == 523)
      {
         set("\x01",eval("\x01") + 387);
      }
      else if(eval("\x01") == 436)
      {
         set("\x01",eval("\x01") + 35);
         var §§pop() = §§pop();
      }
      else if(eval("\x01") == 910)
      {
         set("\x01",eval("\x01") - 655);
         §§push(true);
      }
      else if(eval("\x01") == 72)
      {
         set("\x01",eval("\x01") + 838);
      }
      else if(eval("\x01") == 707)
      {
         set("\x01",eval("\x01") - 271);
         §§push("\x0f");
         §§push(1);
      }
      else if(eval("\x01") == 471)
      {
         set("\x01",eval("\x01") - 290);
         §§push("\x0f");
      }
      else if(eval("\x01") == 573)
      {
         set("\x01",eval("\x01") + 215);
         §§push(!§§pop());
      }
      else if(eval("\x01") == 696)
      {
         set("\x01",eval("\x01") - 523);
         if(§§pop())
         {
            set("\x01",eval("\x01") + 350);
         }
      }
      else
      {
         if(eval("\x01") == 503)
         {
            set("\x01",eval("\x01") - 138);
            §§push(§§pop() or §§pop());
            break;
         }
         if(eval("\x01") == 102)
         {
            set("\x01",eval("\x01") + 605);
         }
         else if(eval("\x01") == 365)
         {
            set("\x01",eval("\x01") + 342);
         }
         else if(eval("\x01") == 788)
         {
            set("\x01",eval("\x01") - 102);
            if(§§pop())
            {
               set("\x01",eval("\x01") - 465);
            }
         }
         else
         {
            if(eval("\x01") != 686)
            {
               if(eval("\x01") == 221)
               {
                  set("\x01",eval("\x01") + 736);
                  if(!_global.com)
                  {
                     _global.com = new Object();
                  }
                  §§pop();
                  if(!_global.com.Newgrounds)
                  {
                     _global.com.Newgrounds = new Object();
                  }
                  §§pop();
                  if(!_global.com.Newgrounds.NewgroundsAPI)
                  {
                     _loc2_ = com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.prototype;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.setMovieVersion = function(v)
                     {
                        if(v)
                        {
                           com.Newgrounds.NewgroundsAPI.version = String(v);
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.setUserEmail = function(e)
                     {
                        com.Newgrounds.NewgroundsAPI.user_email = e;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.setPreload = function(p)
                     {
                        com.Newgrounds.NewgroundsAPI.preload = p;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getPercentLoaded = function()
                     {
                        var _loc2_;
                        var _loc4_;
                        var _loc3_;
                        if(com.Newgrounds.NewgroundsAPI.preload && com.Newgrounds.NewgroundsAPI.preload_items > 0)
                        {
                           _loc2_ = 80;
                           _loc4_ = Math.round(com.Newgrounds.NewgroundsAPI.preload_items_loaded / com.Newgrounds.NewgroundsAPI.preload_items * 20);
                           _loc3_ = Math.round(_root.getBytesLoaded() / _root.getBytesTotal() * _loc2_) + _loc4_;
                        }
                        else
                        {
                           _loc2_ = 100;
                           _loc3_ = Math.round(_root.getBytesLoaded() / _root.getBytesTotal() * _loc2_);
                        }
                        return _loc3_;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.reportNewAsset = function()
                     {
                        if(com.Newgrounds.NewgroundsAPI.preload)
                        {
                           com.Newgrounds.NewgroundsAPI.preload_items++;
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.reportAssetLoaded = function()
                     {
                        if(com.Newgrounds.NewgroundsAPI.preload)
                        {
                           com.Newgrounds.NewgroundsAPI.preload_items_loaded++;
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.populateMedals = function(medal_list)
                     {
                        var _loc2_;
                        var _loc1_;
                        if(com.Newgrounds.NewgroundsAPI.medals === null)
                        {
                           com.Newgrounds.NewgroundsAPI.medals = new Array();
                           _loc2_ = 0;
                           while(_loc2_ < medal_list.length)
                           {
                              _loc1_ = medal_list[_loc2_];
                              com.Newgrounds.NewgroundsAPI.medals.push(new com.Newgrounds.NewgroundsAPIMedal(_loc1_.medal_id,_loc1_.medal_name,_loc1_.medal_value,_loc1_.medal_difficulty,_loc1_.medal_unlocked,_loc1_.medal_icon));
                              _loc2_ = _loc2_ + 1;
                           }
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getOfficialVersionURL = function()
                     {
                        var _loc1_ = com.Newgrounds.NewgroundsAPI.GATEWAY_URL + "?tracker_id=" + com.Newgrounds.NewgroundsAPI.movie_id + "&command_id=" + com.Newgrounds.NewgroundsAPI.getCommandID("loadOfficalVersion") + "&seed=" + Math.random();
                        if(com.Newgrounds.NewgroundsAPI.debug)
                        {
                           _loc1_ += "&debug=1";
                        }
                        return _loc1_;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.hasUserSession = function()
                     {
                        if(com.Newgrounds.NewgroundsAPI.session_id && com.Newgrounds.NewgroundsAPI.publisher_id)
                        {
                           return true;
                        }
                        if(_root.NewgroundsAPI_PublisherID && _root.NewgroundsAPI_SessionID)
                        {
                           return true;
                        }
                        return false;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.isNewgrounds = function()
                     {
                        return com.Newgrounds.NewgroundsAPI.publisher_id == 1 || _root.NewgroundsAPI_PublisherID == 1 || com.Newgrounds.NewgroundsAPI.getHost().toLowerCase().indexOf("ungrounded.net") > -1;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.hasPublisher = function()
                     {
                        return com.Newgrounds.NewgroundsAPI.publisher_id || _root.NewgroundsAPI_PublisherID;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.hasUserEmail = function()
                     {
                        if(com.Newgrounds.NewgroundsAPI.user_email)
                        {
                           return true;
                        }
                        return false;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.isConnected = function()
                     {
                        return com.Newgrounds.NewgroundsAPI.connected;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.connectionTimeOut = function()
                     {
                        clearInterval(com.Newgrounds.NewgroundsAPI.timeout);
                        com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.MOVIE_CONNECTED,false,new com.Newgrounds.NewgroundsAPIError("CONNECTION_FAILED","Connection to NewgroundsAPI gateway timed out."));
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.connectMovie = function(m_id, encrypt_key, debug_mode)
                     {
                        if(com.Newgrounds.NewgroundsAPI.connected)
                        {
                           return undefined;
                        }
                        com.Newgrounds.NewgroundsAPI.sendMessage("Connecting to the Nwgrounds API Gateway...");
                        var _loc2_ = function()
                        {
                           com.Newgrounds.NewgroundsAPI.connectionTimeOut();
                        };
                        com.Newgrounds.NewgroundsAPI.timeout = setInterval(_loc2_,10000,null);
                        if(!m_id)
                        {
                           com.Newgrounds.NewgroundsAPI.fatalError("NewgroundsAPI.connectMovie() - missing required movie_id parameter","connectMovie");
                        }
                        com.Newgrounds.NewgroundsAPI.movie_id = String(m_id);
                        com.Newgrounds.NewgroundsAPI.tracker_id = Number(com.Newgrounds.NewgroundsAPI.movie_id.substring(0,com.Newgrounds.NewgroundsAPI.movie_id.indexOf(":")));
                        com.Newgrounds.NewgroundsAPI.encryption_key = encrypt_key;
                        com.Newgrounds.NewgroundsAPI.debug = debug_mode;
                        if(_root.NewgroundsAPI_PublisherID)
                        {
                           com.Newgrounds.NewgroundsAPI.publisher_id = _root.NewgroundsAPI_PublisherID;
                           if(_root.NewgroundsAPI_SessionID)
                           {
                              com.Newgrounds.NewgroundsAPI.session_id = _root.NewgroundsAPI_SessionID;
                           }
                        }
                        else
                        {
                           if(com.Newgrounds.NewgroundsAPI.debug)
                           {
                              com.Newgrounds.NewgroundsAPI.publisher_id = 1;
                           }
                           com.Newgrounds.NewgroundsAPI.session_id = null;
                           com.Newgrounds.NewgroundsAPI.user_id = 0;
                           com.Newgrounds.NewgroundsAPI.user_name = "Guest";
                        }
                        if(_root.NewgroundsAPI_UserName)
                        {
                           com.Newgrounds.NewgroundsAPI.user_name = _root.NewgroundsAPI_UserName;
                        }
                        if(_root.NewgroundsAPI_UserID)
                        {
                           com.Newgrounds.NewgroundsAPI.user_id = _root.NewgroundsAPI_UserID;
                        }
                        com.Newgrounds.NewgroundsAPI.reportNewAsset();
                        com.Newgrounds.NewgroundsAPI.connected = true;
                        com.Newgrounds.NewgroundsAPI.sendCommand("connectMovie",{host:com.Newgrounds.NewgroundsAPI.getHost(),movie_version:com.Newgrounds.NewgroundsAPI.version});
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getHost = function()
                     {
                        var _loc1_;
                        if(!com.Newgrounds.NewgroundsAPI.host)
                        {
                           _loc1_ = _url;
                           if(_loc1_.indexOf("http://") > -1 or _loc1_.indexOf("https://") > -1)
                           {
                              com.Newgrounds.NewgroundsAPI.host = _loc1_.split("/")[2].toLowerCase();
                           }
                           else
                           {
                              com.Newgrounds.NewgroundsAPI.host = com.Newgrounds.NewgroundsAPI.LOCAL_HOST;
                           }
                        }
                        return com.Newgrounds.NewgroundsAPI.host;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.isPublishedHost = function()
                     {
                        for(var _loc1_ in com.Newgrounds.NewgroundsAPI.PREVIEW_HOSTS)
                        {
                           if(com.Newgrounds.NewgroundsAPI.getHost() == com.Newgrounds.NewgroundsAPI.PREVIEW_HOSTS[_loc1_])
                           {
                              return false;
                           }
                        }
                        return true;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.loadNewgrounds = function()
                     {
                        com.Newgrounds.NewgroundsAPI.sendCommand("loadNewgrounds",{host:com.Newgrounds.NewgroundsAPI.getHost()},true);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.loadMySite = function()
                     {
                        com.Newgrounds.NewgroundsAPI.sendCommand("loadMySite",{host:com.Newgrounds.NewgroundsAPI.getHost()});
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.loadCustomLink = function(link)
                     {
                        com.Newgrounds.NewgroundsAPI.sendCommand("loadCustomLink",{host:com.Newgrounds.NewgroundsAPI.getHost(),link:link},true);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.logCustomEvent = function(event)
                     {
                        com.Newgrounds.NewgroundsAPI.sendCommand("logCustomEvent",{host:com.Newgrounds.NewgroundsAPI.getHost(),event:event});
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.postScore = function(score, value, get_best)
                     {
                        if(!score or value == undefined)
                        {
                           com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID("postScore")},new com.Newgrounds.NewgroundsAPIError("MISSING_PARAM","missing required parameter(s)"));
                           return undefined;
                        }
                        com.Newgrounds.NewgroundsAPI.sendSecureCommand("postScore",{score:score,value:value,get_best:get_best});
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getTodaysScores = function(score, params)
                     {
                        com.Newgrounds.NewgroundsAPI.getScores(score,"t",params,"getTodaysScores");
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getYesterdaysScores = function(score, params)
                     {
                        com.Newgrounds.NewgroundsAPI.getScores(score,"y",params,"getYesterdaysScores");
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getThisWeeksScores = function(score, params)
                     {
                        com.Newgrounds.NewgroundsAPI.getScores(score,"w",params,"getThisWeeksScores");
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getThisMonthsScores = function(score, params)
                     {
                        com.Newgrounds.NewgroundsAPI.getScores(score,"m",params,"getThisMonthsScores");
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getThisYearsScores = function(score, params)
                     {
                        com.Newgrounds.NewgroundsAPI.getScores(score,"y",params,"getThisYearsScores");
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getAlltimeScores = function(score, params)
                     {
                        com.Newgrounds.NewgroundsAPI.getScores(score,"a",params,"getAlltimeScores");
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getScores = function(score, period, params, command_name)
                     {
                        if(!score)
                        {
                           com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID(command_name)},new com.Newgrounds.NewgroundsAPIError("MISSING_PARAM","missing required score name"));
                           return undefined;
                        }
                        if(!params)
                        {
                           params = new Object();
                        }
                        if(!com.Newgrounds.NewgroundsAPI.hasUserSession())
                        {
                           com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.SCORES_LOADED,false,new com.Newgrounds.NewgroundsAPIError("SITE_ID_REQUIRED","Host \'" + com.Newgrounds.NewgroundsAPI.getHost() + "\' does not have high scores enabled"));
                           return undefined;
                        }
                        params.publisher_id = com.Newgrounds.NewgroundsAPI.publisher_id;
                        params.period = period;
                        params.score = score;
                        var _loc3_;
                        if(params.user_id)
                        {
                           _loc3_ = period;
                        }
                        else
                        {
                           _loc3_ = period + "-u";
                        }
                        if(com.Newgrounds.NewgroundsAPI.score_page_counts[_loc3_] == undefined)
                        {
                           params.request_page_count = true;
                        }
                        com.Newgrounds.NewgroundsAPI.sendCommand("getScores",params);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.unlockMedal = function(medal)
                     {
                        if(!medal)
                        {
                           com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID("unlockMedal")},new com.Newgrounds.NewgroundsAPIError("MISSING_PARAM","missing required medal name"));
                           return undefined;
                        }
                        if(typeof medal != "object")
                        {
                           medal = com.Newgrounds.NewgroundsAPI.getMedal(medal);
                        }
                        com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.UNLOCK_MEDAL,true,{medal:medal});
                        var _loc2_;
                        var _loc1_;
                        if(com.Newgrounds.NewgroundsAPI.hasUserSession() or com.Newgrounds.NewgroundsAPI.debug)
                        {
                           com.Newgrounds.NewgroundsAPI.sendMessage("Attempting to unlock \'" + medal.getName() + "\'");
                           _loc2_ = new Object();
                           _loc2_.medal_id = medal.getID();
                           com.Newgrounds.NewgroundsAPI.sendSecureCommand("unlockMedal",_loc2_);
                        }
                        else
                        {
                           com.Newgrounds.NewgroundsAPI.sendMessage("Unlocking \'" + medal.getName() + "\'");
                           medal.setUnlocked(true);
                           _loc1_ = com.Newgrounds.NewgroundsAPI.loadLocal("medals_unlocked");
                           if(!_loc1_)
                           {
                              _loc1_ = new Object();
                           }
                           _loc1_[medal.getID()] = true;
                           com.Newgrounds.NewgroundsAPI.saveLocal("medals_unlocked",_loc1_);
                           com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.UNLOCK_MEDAL,true,{medal:medal});
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.loadMedals = function()
                     {
                        if(com.Newgrounds.NewgroundsAPI.medals)
                        {
                           com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.MEDALS_LOADED,true,{medals:com.Newgrounds.NewgroundsAPI.medals});
                           return undefined;
                        }
                        var _loc1_ = new Object();
                        if(com.Newgrounds.NewgroundsAPI.hasUserSession())
                        {
                           _loc1_.publisher_id = com.Newgrounds.NewgroundsAPI.publisher_id;
                           _loc1_.user_id = com.Newgrounds.NewgroundsAPI.user_id;
                        }
                        com.Newgrounds.NewgroundsAPI.sendCommand("getMedals",_loc1_);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getMedals = function()
                     {
                        return com.Newgrounds.NewgroundsAPI.medals;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getMedal = function(identifier)
                     {
                        var _loc1_;
                        for(var _loc3_ in com.Newgrounds.NewgroundsAPI.medals)
                        {
                           _loc1_ = com.Newgrounds.NewgroundsAPI.medals[_loc3_];
                           if(typeof identifier == "string" && _loc1_.getName() == identifier)
                           {
                              return _loc1_;
                           }
                           if(_loc1_.getID() == identifier)
                           {
                              return _loc1_;
                           }
                        }
                        com.Newgrounds.NewgroundsAPI.sendWarning("Could not find the medal \'" + identifier + "\'");
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.saveLocal = function(save_id, save_data, size_allocation)
                     {
                        if(!com.Newgrounds.NewgroundsAPI.sharedObjects[save_id])
                        {
                           com.Newgrounds.NewgroundsAPI.sharedObjects[save_id] = SharedObject.getLocal("ng_ap_secure_" + com.Newgrounds.NewgroundsAPI.movie_id + "_" + save_id);
                        }
                        com.Newgrounds.NewgroundsAPI.sharedObjects[save_id].data[save_id] = com.Newgrounds.NewgroundsAPI.encodeData(save_data);
                        com.Newgrounds.NewgroundsAPI.sharedObjects[save_id].flush();
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.loadLocal = function(save_id)
                     {
                        if(!com.Newgrounds.NewgroundsAPI.sharedObjects[save_id])
                        {
                           com.Newgrounds.NewgroundsAPI.sharedObjects[save_id] = SharedObject.getLocal("ng_ap_secure_" + com.Newgrounds.NewgroundsAPI.movie_id + "_" + save_id);
                        }
                        com.Newgrounds.NewgroundsAPI.sharedObjects[save_id].flush();
                        com.Newgrounds.NewgroundsAPI.echo("sharedobject " + save_id + " is: " + com.Newgrounds.NewgroundsAPI.sharedObjects[save_id].data[save_id]);
                        if(com.Newgrounds.NewgroundsAPI.sharedObjects[save_id].data[save_id])
                        {
                           com.Newgrounds.NewgroundsAPI.echo("decoded: " + com.Newgrounds.NewgroundsAPI.decodeData(com.Newgrounds.NewgroundsAPI.sharedObjects[save_id].data[save_id]));
                           return com.Newgrounds.NewgroundsAPI.decodeData(com.Newgrounds.NewgroundsAPI.sharedObjects[save_id].data[save_id]);
                        }
                        return null;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.encodeData = function(data)
                     {
                        return com.Newgrounds.NewgroundsAPI.compressHex(com.Newgrounds.RC4.encrypt(com.Newgrounds.JSON.encode(data),com.Newgrounds.NewgroundsAPI.encryption_key));
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.decodeData = function(base)
                     {
                        return com.Newgrounds.JSON.decode(com.Newgrounds.RC4.decrypt(com.Newgrounds.NewgroundsAPI.uncompressHex(base),com.Newgrounds.NewgroundsAPI.encryption_key));
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.compressHex = function(hex_value)
                     {
                        var _loc5_ = hex_value.length % 6;
                        var _loc4_ = "";
                        var _loc1_ = 0;
                        var _loc2_;
                        while(_loc1_ < hex_value.length)
                        {
                           _loc2_ = Number("0x" + hex_value.substr(_loc1_,6));
                           _loc4_ += com.Newgrounds.NewgroundsAPI.compressor.encode(_loc2_,4);
                           _loc1_ += 6;
                        }
                        return _loc5_ + _loc4_;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.uncompressHex = function(base_value)
                     {
                        var _loc8_ = Number(base_value.charAt(0));
                        var _loc7_ = "";
                        var _loc3_;
                        var _loc2_ = 1;
                        var _loc6_;
                        var _loc5_;
                        var _loc1_;
                        while(_loc2_ < base_value.length)
                        {
                           _loc6_ = base_value.substr(_loc2_,4);
                           _loc5_ = com.Newgrounds.NewgroundsAPI.compressor.decode(_loc6_);
                           _loc1_ = com.Newgrounds.NewgroundsAPI.dec2hex(_loc5_);
                           if(_loc2_ + 4 < base_value.length)
                           {
                              _loc3_ = 6;
                           }
                           else
                           {
                              _loc3_ = _loc8_;
                           }
                           while(_loc1_.length < _loc3_)
                           {
                              _loc1_ = "0" + _loc1_;
                           }
                           _loc7_ += _loc1_;
                           _loc2_ += 4;
                        }
                        return _loc7_;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.dec2hex = function(dec)
                     {
                        var _loc4_ = "0123456789ABCDEF";
                        var _loc3_ = "";
                        var _loc2_;
                        while(dec > 0)
                        {
                           _loc2_ = dec % 16;
                           _loc3_ = _loc4_.charAt(_loc2_) + _loc3_;
                           dec = (dec - _loc2_) / 16;
                        }
                        return _loc3_;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.saveFile = function(folder, filename, contents, thumbnail_source)
                     {
                        var _loc1_;
                        if(!com.Newgrounds.NewgroundsAPI.save_file)
                        {
                           com.Newgrounds.NewgroundsAPI.save_file = new com.Newgrounds.NewgroundsAPISaveFile(com.Newgrounds.NewgroundsAPI.movie_id,folder,filename);
                           com.Newgrounds.NewgroundsAPI.save_file.setContents(contents);
                           if(thumbnail_source)
                           {
                              com.Newgrounds.NewgroundsAPI.save_file.setThumbnail(thumbnail_source);
                           }
                           com.Newgrounds.NewgroundsAPI.save_file.onError = function(msg)
                           {
                              var _loc1_ = new com.Newgrounds.NewgroundsAPIError("PERMISSION_DENIED",msg);
                              com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID("saveFile")},_loc1_);
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.FILE_SAVED,false,_loc1_);
                           };
                           com.Newgrounds.NewgroundsAPI.save_file.onCancel = function(msg)
                           {
                              var _loc1_ = new com.Newgrounds.NewgroundsAPIError("USER_CANCELLED",msg);
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.FILE_SAVED,false,_loc1_);
                           };
                           com.Newgrounds.NewgroundsAPI.save_file.submit();
                        }
                        else
                        {
                           _loc1_ = new com.Newgrounds.NewgroundsAPIError("UPLOAD_IN_PROGRESS","Please wait for the previous file to finish uploading");
                           com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID("saveFile")},_loc1_);
                           com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.FILE_SAVED,false,_loc1_);
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.checkFilePrivs = function(folder, filename)
                     {
                        var _loc1_;
                        if(com.Newgrounds.NewgroundsAPI.user_id)
                        {
                           _loc1_ = com.Newgrounds.NewgroundsAPI.user_id;
                        }
                        else
                        {
                           _loc1_ = 0;
                        }
                        var _loc2_ = {folder:folder,filename:filename,user_id:_loc1_,publisher_id:com.Newgrounds.NewgroundsAPI.publisher_id};
                        com.Newgrounds.NewgroundsAPI.sendCommand("checkFilePrivs",_loc2_);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.finishFileSave = function(folder, filename, description, share, file, thumbnail)
                     {
                        var _loc2_;
                        _loc2_ = {folder:folder,filename:filename,description:description,share:share};
                        var _loc1_;
                        _loc1_ = {file:file,thumbnail:thumbnail};
                        com.Newgrounds.NewgroundsAPI.sendSecureCommand("saveFile",_loc2_,null,_loc1_);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getFiles = function(folder, options)
                     {
                        var _loc7_ = {name:1,date:2,score:3};
                        var _loc2_ = {user_only:false,sort_on:"date",page:1,results_per_page:20,sort_descending:true};
                        var _loc6_ = new Array();
                        for(var _loc10_ in _loc7_)
                        {
                           _loc6_.push("\'" + _loc10_ + "\'");
                        }
                        var _loc4_ = new Array();
                        for(var _loc9_ in _loc2_)
                        {
                           _loc4_.push("\'" + _loc9_ + "\'");
                        }
                        var _loc3_;
                        if(options.sort_descending && !_loc7_[options.sort_descending])
                        {
                           _loc3_ = new com.Newgrounds.NewgroundsAPIError("MISSING_PARAM","\'" + options.sort_descending + "\' is not a valid sort_on value.  Valid values are: " + _loc6_.join(", "));
                           com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID("getFiles")},_loc3_);
                           delete options.sort_descending;
                        }
                        var _loc8_;
                        if(options)
                        {
                           for(_loc10_ in options)
                           {
                              if(_loc2_[_loc10_] == undefined)
                              {
                                 _loc3_ = new com.Newgrounds.NewgroundsAPIError("MISSING_PARAM","\'" + _loc10_ + "\' is not a valid option.  Valid options are: " + _loc4_.join(", "));
                                 com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID("getFiles")},_loc3_);
                                 delete options[_loc10_];
                              }
                              else if(typeof options[_loc10_] != typeof _loc2_[_loc10_])
                              {
                                 _loc3_ = new com.Newgrounds.NewgroundsAPIError("MISSING_PARAM","option \'" + _loc10_ + "\' should be the following type: " + typeof _loc2_[_loc10_]);
                                 com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID("getFiles")},_loc3_);
                                 delete options[_loc10_];
                              }
                           }
                           _loc8_ = options;
                        }
                        else
                        {
                           _loc8_ = new Object();
                        }
                        if(com.Newgrounds.NewgroundsAPI.hasUserSession())
                        {
                           _loc8_.publisher_id = com.Newgrounds.NewgroundsAPI.publisher_id;
                           _loc8_.user_id = com.Newgrounds.NewgroundsAPI.user_id;
                        }
                        _loc8_.folder = folder;
                        com.Newgrounds.NewgroundsAPI.sendCommand("getFiles",_loc8_);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getConfirmation = function(command_name, event, msg, target, confirm, cancel)
                     {
                        var _loc1_ = new com.Newgrounds.NewgroundsAPIError("CONFIRM_REQUEST",msg);
                        _loc1_.confirm = function()
                        {
                           target[confirm]();
                        };
                        _loc1_.cancel = function()
                        {
                           target[cancel]();
                        };
                        _loc1_.command = com.Newgrounds.NewgroundsAPI.getCommandID(command_name);
                        com.Newgrounds.NewgroundsAPI.callListener(event,false,_loc1_);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.doBlockHost = function(event)
                     {
                        _root.stop();
                        com.Newgrounds.NewgroundsAPI.initTextFormats();
                        _root.createEmptyMovieClip("NGAPI_deny_host_overlay",_root.getNextHighestDepth());
                        _root.NGAPI_deny_host_overlay.lineStyle(20,0,100);
                        _root.NGAPI_deny_host_overlay.beginFill(6684672);
                        _root.NGAPI_deny_host_overlay.moveTo(0,0);
                        _root.NGAPI_deny_host_overlay.lineTo(Stage.width,0);
                        _root.NGAPI_deny_host_overlay.lineTo(Stage.width,Stage.height);
                        _root.NGAPI_deny_host_overlay.lineTo(0,Stage.height);
                        _root.NGAPI_deny_host_overlay.lineTo(0,0);
                        _root.NGAPI_deny_host_overlay.endFill();
                        var _loc2_ = "This movie has not been approved for use on " + com.Newgrounds.NewgroundsAPI.getHost() + ".";
                        _loc2_ += "\r\rFor an aproved copy, please visit:\r";
                        var _loc4_ = _loc2_.length;
                        _loc2_ += event.data.movie_url;
                        var _loc3_ = _loc2_.length;
                        _root.NGAPI_deny_host_overlay.createTextField("mousekill",100,0,0,Stage.width,Stage.height);
                        _root.NGAPI_deny_host_overlay.createTextField("error",101,(Stage.width - 400) / 2,Stage.height / 2 - 100,400,200);
                        _root.NGAPI_deny_host_overlay.error.text = "ERROR!";
                        _root.NGAPI_deny_host_overlay.error.setTextFormat(com.Newgrounds.NewgroundsAPI.error_format);
                        _root.NGAPI_deny_host_overlay.createTextField("message",102,(Stage.width - 400) / 2,Stage.height / 2,400,200);
                        _root.NGAPI_deny_host_overlay.message.text = _loc2_;
                        _root.NGAPI_deny_host_overlay.message.multiline = true;
                        _root.NGAPI_deny_host_overlay.message.wordWrap = true;
                        _root.NGAPI_deny_host_overlay.message.html = true;
                        _root.NGAPI_deny_host_overlay.message.setTextFormat(com.Newgrounds.NewgroundsAPI.normal_format);
                        com.Newgrounds.NewgroundsAPI.link_format.url = event.data.redirect_url;
                        _root.NGAPI_deny_host_overlay.message.setTextFormat(_loc4_,_loc3_,com.Newgrounds.NewgroundsAPI.link_format);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.onNewVersionAvailable = function(event)
                     {
                        _root.stop();
                        com.Newgrounds.NewgroundsAPI.initTextFormats();
                        var _loc2_ = new Object();
                        _loc2_.x = Stage.width / 2;
                        _loc2_.y = Stage.height / 2;
                        _root.createEmptyMovieClip("NGAPI_new_version_overlay",_root.getNextHighestDepth());
                        _root.NGAPI_new_version_overlay.lineStyle(1,0,100);
                        _root.NGAPI_new_version_overlay.beginFill(0,70);
                        _root.NGAPI_new_version_overlay.moveTo(-10,-10);
                        _root.NGAPI_new_version_overlay.lineTo(-10,1000);
                        _root.NGAPI_new_version_overlay.lineTo(1000,1000);
                        _root.NGAPI_new_version_overlay.lineTo(1000,-10);
                        _root.NGAPI_new_version_overlay.lineTo(-10,-10);
                        _root.NGAPI_new_version_overlay.endFill();
                        _root.NGAPI_new_version_overlay.lineStyle(10,0,100);
                        _root.NGAPI_new_version_overlay.beginFill(51);
                        _root.NGAPI_new_version_overlay.moveTo(_loc2_.x - 240,_loc2_.y - 120);
                        _root.NGAPI_new_version_overlay.lineTo(_loc2_.x + 240,_loc2_.y - 120);
                        _root.NGAPI_new_version_overlay.lineTo(_loc2_.x + 240,_loc2_.y + 80);
                        _root.NGAPI_new_version_overlay.lineTo(_loc2_.x - 240,_loc2_.y + 80);
                        _root.NGAPI_new_version_overlay.lineTo(_loc2_.x - 240,_loc2_.y - 120);
                        _root.NGAPI_new_version_overlay.endFill();
                        _root.NGAPI_new_version_overlay.createEmptyMovieClip("exit",1000);
                        _root.NGAPI_new_version_overlay.exit.lineStyle(2,39423,100);
                        _root.NGAPI_new_version_overlay.exit.beginFill(0,50);
                        _root.NGAPI_new_version_overlay.exit.moveTo(_loc2_.x + 210,_loc2_.y - 110);
                        _root.NGAPI_new_version_overlay.exit.lineTo(_loc2_.x + 230,_loc2_.y - 110);
                        _root.NGAPI_new_version_overlay.exit.lineTo(_loc2_.x + 230,_loc2_.y - 90);
                        _root.NGAPI_new_version_overlay.exit.lineTo(_loc2_.x + 210,_loc2_.y - 90);
                        _root.NGAPI_new_version_overlay.exit.lineTo(_loc2_.x + 210,_loc2_.y - 110);
                        _root.NGAPI_new_version_overlay.exit.endFill();
                        _root.NGAPI_new_version_overlay.exit.moveTo(_loc2_.x + 214,_loc2_.y - 106);
                        _root.NGAPI_new_version_overlay.exit.lineTo(_loc2_.x + 226,_loc2_.y - 94);
                        _root.NGAPI_new_version_overlay.exit.moveTo(_loc2_.x + 226,_loc2_.y - 106);
                        _root.NGAPI_new_version_overlay.exit.lineTo(_loc2_.x + 214,_loc2_.y - 94);
                        _root.NGAPI_new_version_overlay.exit.onMouseUp = function()
                        {
                           if(_root.NGAPI_new_version_overlay.exit.hitTest(_root._xmouse,_root._ymouse))
                           {
                              _root.NGAPI_new_version_overlay.removeMovieClip();
                           }
                        };
                        var _loc3_ = "Version " + event.data.movie_version + " is now available at:" + "\n";
                        var _loc6_ = _loc3_.length;
                        _loc3_ += event.data.movie_url;
                        var _loc4_ = _loc3_.length;
                        _root.NGAPI_new_version_overlay.createTextField("mouseblocker",99,-10,-10,1000,1000);
                        _root.NGAPI_new_version_overlay.createTextField("newversion",100,_loc2_.x - 210,_loc2_.y - 90,400,80);
                        _root.NGAPI_new_version_overlay.newversion.text = "New Version Available!";
                        _root.NGAPI_new_version_overlay.newversion.setTextFormat(com.Newgrounds.NewgroundsAPI.header_format);
                        _root.NGAPI_new_version_overlay.createTextField("message",101,(Stage.width - 400) / 2,Stage.height / 2,400,40);
                        _root.NGAPI_new_version_overlay.message.text = _loc3_;
                        _root.NGAPI_new_version_overlay.message.multiline = true;
                        _root.NGAPI_new_version_overlay.message.wordWrap = true;
                        _root.NGAPI_new_version_overlay.message.html = true;
                        _root.NGAPI_new_version_overlay.message.setTextFormat(com.Newgrounds.NewgroundsAPI.normal_format);
                        com.Newgrounds.NewgroundsAPI.link_format.url = event.data.redirect_url;
                        _root.NGAPI_new_version_overlay.message.setTextFormat(_loc6_,_loc4_,com.Newgrounds.NewgroundsAPI.link_format);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.initTextFormats = function()
                     {
                        if(!com.Newgrounds.NewgroundsAPI.error_format)
                        {
                           com.Newgrounds.NewgroundsAPI.error_format = new TextFormat();
                           com.Newgrounds.NewgroundsAPI.error_format.font = "Arial Black";
                           com.Newgrounds.NewgroundsAPI.error_format.size = 48;
                           com.Newgrounds.NewgroundsAPI.error_format.color = 16711680;
                        }
                        if(!com.Newgrounds.NewgroundsAPI.header_format)
                        {
                           com.Newgrounds.NewgroundsAPI.header_format = new TextFormat();
                           com.Newgrounds.NewgroundsAPI.header_format.font = "Arial Black";
                           com.Newgrounds.NewgroundsAPI.header_format.size = 24;
                           com.Newgrounds.NewgroundsAPI.header_format.color = 16777215;
                        }
                        if(!com.Newgrounds.NewgroundsAPI.normal_format)
                        {
                           com.Newgrounds.NewgroundsAPI.normal_format = new TextFormat();
                           com.Newgrounds.NewgroundsAPI.normal_format.font = "Arial";
                           com.Newgrounds.NewgroundsAPI.normal_format.bold = true;
                           com.Newgrounds.NewgroundsAPI.normal_format.size = 12;
                           com.Newgrounds.NewgroundsAPI.normal_format.color = 16777215;
                        }
                        if(!com.Newgrounds.NewgroundsAPI.link_format)
                        {
                           com.Newgrounds.NewgroundsAPI.link_format = new TextFormat();
                           com.Newgrounds.NewgroundsAPI.link_format.color = 16776960;
                           com.Newgrounds.NewgroundsAPI.link_format.underline = true;
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.doEvent = function(e)
                     {
                        var _loc6_;
                        var _loc8_;
                        var _loc3_;
                        var _loc2_;
                        var _loc9_;
                        var _loc4_;
                        var _loc7_;
                        var _loc17_;
                        switch(com.Newgrounds.NewgroundsAPI.getCommandName(e.command_id))
                        {
                           case "connectMovie":
                              clearInterval(com.Newgrounds.NewgroundsAPI.timeout);
                              com.Newgrounds.NewgroundsAPI.sendMessage("You have successfully connected to the Newgrounds API Gateway");
                              com.Newgrounds.NewgroundsAPI.sendMessage("Movie identified as \"" + e.movie_name + "\"");
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.MOVIE_CONNECTED,e.success,{movie_name:e.movie_name});
                              _loc6_ = false;
                              if(e.ad_status === -1)
                              {
                                 _loc8_ = "This movie was not approved to run Flash Ads.";
                                 com.Newgrounds.NewgroundsAPI.sendWarning(_loc8_);
                                 com.Newgrounds.NewgroundsAPI.sendWarning("visit " + com.Newgrounds.NewgroundsAPI.AD_TERMS_URL + " to view our approval guidelines");
                                 if(!e.ad_url)
                                 {
                                    com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.ADS_APPROVED,false,new com.Newgrounds.NewgroundsAPIError("FLASH_ADS_NOT_APPROVED",_loc8_));
                                 }
                                 else
                                 {
                                    _loc6_ = true;
                                 }
                              }
                              else if(e.ad_status === 0)
                              {
                                 _loc8_ = "Flash Ads are currently awaiting approval.";
                                 com.Newgrounds.NewgroundsAPI.sendNotice(_loc8_);
                                 if(!e.ad_url)
                                 {
                                    com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.ADS_APPROVED,false,new com.Newgrounds.NewgroundsAPIError("FLASH_ADS_NOT_APPROVED",_loc8_));
                                 }
                                 else
                                 {
                                    _loc6_ = true;
                                 }
                              }
                              if(e.ad_url)
                              {
                                 com.Newgrounds.NewgroundsAPI.ad_url = unescape(e.ad_url);
                                 if(!_loc6_)
                                 {
                                    com.Newgrounds.NewgroundsAPI.sendMessage("This movie has been approved to run Flash Ads!");
                                 }
                                 com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.ADS_APPROVED,true);
                              }
                              if(e.deny_host)
                              {
                                 _loc8_ = com.Newgrounds.NewgroundsAPI.getHost() + " does not have permission to run this movie!";
                                 com.Newgrounds.NewgroundsAPI.sendWarning(_loc8_);
                                 com.Newgrounds.NewgroundsAPI.sendWarning("\tUpdate your API configuration to unblock " + com.Newgrounds.NewgroundsAPI.getHost());
                                 com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.HOST_BLOCKED,true,{movie_url:unescape(e.movie_url),redirect_url:com.Newgrounds.NewgroundsAPI.getOfficialVersionURL()});
                              }
                              else if(e.movie_version)
                              {
                                 com.Newgrounds.NewgroundsAPI.sendWarning("According to your API Configuration, this version is out of date.");
                                 if(com.Newgrounds.NewgroundsAPI.version)
                                 {
                                    com.Newgrounds.NewgroundsAPI.sendWarning("\tThe this movie is version " + com.Newgrounds.NewgroundsAPI.version);
                                 }
                                 com.Newgrounds.NewgroundsAPI.sendWarning("\tThe most current version is " + e.movie_version);
                                 com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.NEW_VERSION_AVAILABLE,true,{movie_version:e.movie_version,movie_url:unescape(e.movie_url),redirect_url:com.Newgrounds.NewgroundsAPI.getOfficialVersionURL()});
                              }
                              if(e.request_portal_url)
                              {
                                 com.Newgrounds.NewgroundsAPI.sendCommand("setPortalID",{portal_url:_url});
                              }
                              if(e.medals)
                              {
                                 com.Newgrounds.NewgroundsAPI.populateMedals(e.medals);
                                 if(!com.Newgrounds.NewgroundsAPI.hasUserSession() and !com.Newgrounds.NewgroundsAPI.debug)
                                 {
                                    com.Newgrounds.NewgroundsAPI.echo("checking for sharedobject medals...");
                                    _loc3_ = com.Newgrounds.NewgroundsAPI.loadLocal("medals_unlocked");
                                    if(_loc3_)
                                    {
                                       for(var _loc5_ in _loc3_)
                                       {
                                          _loc5_ = Number(_loc5_);
                                          if(_loc3_[_loc5_])
                                          {
                                             _loc2_ = com.Newgrounds.NewgroundsAPI.getMedal(_loc5_);
                                             com.Newgrounds.NewgroundsAPI.echo("now unlocking " + _loc2_.getName());
                                             _loc2_.setUnlocked(true);
                                          }
                                       }
                                    }
                                 }
                              }
                              com.Newgrounds.NewgroundsAPI.reportAssetLoaded();
                              break;
                           case "logCustomEvent":
                              if(e.success)
                              {
                                 com.Newgrounds.NewgroundsAPI.sendMessage("Event \'" + e.event + "\' was logged.");
                              }
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.EVENT_LOGGED,e.success,{event:e.event});
                              break;
                           case "postScore":
                              if(e.success)
                              {
                                 _loc4_ = "User";
                                 if(com.Newgrounds.NewgroundsAPI.user_email)
                                 {
                                    _loc4_ = com.Newgrounds.NewgroundsAPI.user_email;
                                 }
                                 else if(com.Newgrounds.NewgroundsAPI.user_name)
                                 {
                                    _loc4_ = com.Newgrounds.NewgroundsAPI.user_name;
                                 }
                                 com.Newgrounds.NewgroundsAPI.sendMessage(_loc4_ + " posted " + e.value + " to \'" + e.score + "\'");
                                 _loc9_ = {score:e.score,value:e.value,username:_loc4_};
                              }
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.SCORE_POSTED,e.success,_loc9_);
                              break;
                           case "getScores":
                              _loc9_ = new Object();
                              if(e.user_id)
                              {
                                 _loc7_ = e.period;
                              }
                              else
                              {
                                 _loc7_ = e.period + "-u";
                              }
                              if(e.total_pages)
                              {
                                 com.Newgrounds.NewgroundsAPI.score_page_counts[_loc7_] = e.total_pages;
                              }
                              _loc9_.user_id = e.user_id;
                              _loc9_.current_page = e.current_page;
                              _loc9_.total_pages = com.Newgrounds.NewgroundsAPI.score_page_counts[_loc7_];
                              _loc9_.scores = e.scores;
                              _loc9_.period = com.Newgrounds.NewgroundsAPI.getPeriodName(e.period);
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.SCORES_LOADED,e.success,_loc9_);
                              break;
                           case "unlockMedal":
                              _loc17_ = com.Newgrounds.NewgroundsAPI.getMedal(e.medal_name);
                              _loc17_.setUnlocked(true);
                              com.Newgrounds.NewgroundsAPI.sendMessage("Successfuly unlocked \'" + _loc17_.getName() + "\'");
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.MEDAL_UNLOCKED,e.success,{medal:_loc17_});
                              break;
                           case "getMedals":
                              com.Newgrounds.NewgroundsAPI.populateMedals(e.medals);
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.MEDALS_LOADED,e.success,{medals:com.Newgrounds.NewgroundsAPI.medals});
                              break;
                           case "getFiles":
                           case "getSystemFiles":
                           case "saveFile":
                              com.Newgrounds.NewgroundsAPI.save_file = null;
                              _loc9_ = {file_id:e.file_id,filename:e.filename,file_url:e.file_url,thumbnail:e.thumbnail,icon:e.icon};
                              com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.FILE_SAVED,e.success,_loc9_);
                              break;
                           case "checkFilePrivs":
                              if(com.Newgrounds.NewgroundsAPI.save_file)
                              {
                                 com.Newgrounds.NewgroundsAPI.save_file.checkPrivs(e);
                              }
                              else
                              {
                                 _loc9_ = {filename:e.filename,folder:e.folder,can_read:e.can_read,can_write:e.can_write};
                                 com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.FILE_PRIVS_LOADED,e.success,_loc9_);
                              }
                           default:
                              return;
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.setDefaultListeners = function()
                     {
                        var _loc1_ = new Array();
                        _loc1_[com.Newgrounds.NewgroundsAPI.events.HOST_BLOCKED] = {listener:com.Newgrounds.NewgroundsAPI.doBlockHost,is_default_listener:true};
                        _loc1_[com.Newgrounds.NewgroundsAPI.events.NEW_VERSION_AVAILABLE] = {listener:com.Newgrounds.NewgroundsAPI.onNewVersionAvailable,is_default_listener:true};
                        return _loc1_;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.addDefaultEventListener = function(event, listener, params)
                     {
                        if(!com.Newgrounds.NewgroundsAPI.listeners[event] or com.Newgrounds.NewgroundsAPI.listeners[event].is_default_listener == true)
                        {
                           com.Newgrounds.NewgroundsAPI.echo("adding default event " + com.Newgrounds.NewgroundsAPI.getEventName(event));
                           com.Newgrounds.NewgroundsAPI.listeners[event] = {listener:listener,params:params,is_default_listener:true};
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.addEventListener = function(event, listener, params)
                     {
                        com.Newgrounds.NewgroundsAPI.echo("adding event " + com.Newgrounds.NewgroundsAPI.getEventName(event));
                        com.Newgrounds.NewgroundsAPI.listeners[event] = {listener:listener,params:params};
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.removeEventListener = function(event)
                     {
                        delete com.Newgrounds.NewgroundsAPI.listeners[event];
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getEventName = function(event)
                     {
                        for(var _loc2_ in com.Newgrounds.NewgroundsAPI.events)
                        {
                           if(com.Newgrounds.NewgroundsAPI.events[_loc2_] == event)
                           {
                              return _loc2_;
                           }
                        }
                        return undefined;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.callListener = function(event, success, data, target)
                     {
                        com.Newgrounds.NewgroundsAPI.echo("Fired Event: " + com.Newgrounds.NewgroundsAPI.getEventName(event));
                        if(com.Newgrounds.NewgroundsAPI.listeners[event])
                        {
                           if(data.isError())
                           {
                              com.Newgrounds.NewgroundsAPI.listeners[event].listener({event:event,success:success,error:data,target:target},com.Newgrounds.NewgroundsAPI.listeners[event].params);
                           }
                           else
                           {
                              com.Newgrounds.NewgroundsAPI.listeners[event].listener({event:event,success:success,data:data,target:target},com.Newgrounds.NewgroundsAPI.listeners[event].params);
                           }
                        }
                        if(event == com.Newgrounds.NewgroundsAPI.events.MOVIE_CONNECTED && !success)
                        {
                           com.Newgrounds.NewgroundsAPI.connected = false;
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getCommandName = function(id)
                     {
                        return id;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getCommandID = function(name)
                     {
                        return name;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getPeriodAliases = function()
                     {
                        var _loc1_ = new Object();
                        for(var _loc2_ in com.Newgrounds.NewgroundsAPI.period_aliases)
                        {
                           _loc1_[com.Newgrounds.NewgroundsAPI.period_aliases[_loc2_].alias] = _loc2_;
                        }
                        return _loc1_;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getPeriodName = function(p)
                     {
                        for(var _loc2_ in com.Newgrounds.NewgroundsAPI.period_aliases)
                        {
                           if(_loc2_ == p)
                           {
                              return com.Newgrounds.NewgroundsAPI.period_aliases[_loc2_].name;
                           }
                        }
                        return null;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.getPeriodAlias = function(p)
                     {
                        for(var _loc2_ in com.Newgrounds.NewgroundsAPI.period_aliases)
                        {
                           if(_loc2_ == p)
                           {
                              return com.Newgrounds.NewgroundsAPI.period_aliases[_loc2_].alias;
                           }
                        }
                        return null;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.sendError = function(c, e)
                     {
                        if(com.Newgrounds.NewgroundsAPI.getCommandName(c.command_id) === "connectMovie")
                        {
                           clearInterval(com.Newgrounds.NewgroundsAPI.timeout);
                           com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.MOVIE_CONNECTED,false,e);
                        }
                        trace("[NewgroundsAPI ERROR] :: " + com.Newgrounds.NewgroundsAPI.getCommandName(c.command_id) + "() - " + e.name + ":" + "\n" + "\t\t\t\t" + e.message);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.sendWarning = function(m, c)
                     {
                        if(c)
                        {
                           m += "\r[NewgroundsAPI WARNING] :: \tSee " + com.Newgrounds.NewgroundsAPI.COMMANDS_WIKI_URL + c.toLowerCase() + " for additional information.";
                        }
                        trace("[NewgroundsAPI WARNING] :: " + m);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.sendNotice = function(m, c)
                     {
                        if(c)
                        {
                           m += "\r[NewgroundsAPI NOTICE] :: \tSee " + com.Newgrounds.NewgroundsAPI.COMMANDS_WIKI_URL + c.toLowerCase() + " for additional information.";
                        }
                        trace("[NewgroundsAPI NOTICE] :: " + m);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.fatalError = function(m, c)
                     {
                        if(c)
                        {
                           m += "\r\tSee " + com.Newgrounds.NewgroundsAPI.COMMANDS_WIKI_URL + c.toLowerCase() + " for additional information.";
                        }
                        throw "***ERROR*** frame=" + _root._currentframe + ", class=NewgroundsAPI" + "\n" + "\n" + m;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.sendSecureCommand = function(command, secure_params, unsecure_params, files)
                     {
                        if(!com.Newgrounds.NewgroundsAPI.debug && !com.Newgrounds.NewgroundsAPI.hasUserSession() && !com.Newgrounds.NewgroundsAPI.hasUserEmail())
                        {
                           com.Newgrounds.NewgroundsAPI.sendError({command_id:com.Newgrounds.NewgroundsAPI.getCommandID(command)},new com.Newgrounds.NewgroundsAPIError("IDENTIFICATION_REQUIRED","You must be logged in or provide an e-mail address ( using NewgroundsAPI.setUserEmail(\"name@domain.com\"); ) to use " + command + "()."));
                           return undefined;
                        }
                        if(!command)
                        {
                           com.Newgrounds.NewgroundsAPI.fatalError("Missing command","sendSecureCommand");
                        }
                        if(!secure_params)
                        {
                           com.Newgrounds.NewgroundsAPI.fatalError("Missing secure_params","sendSecureCommand");
                        }
                        if(!unsecure_params)
                        {
                           unsecure_params = new Object();
                        }
                        var _loc2_ = "";
                        var _loc1_ = 0;
                        while(_loc1_ < 16)
                        {
                           _loc2_ += com.Newgrounds.NewgroundsAPI.compression_radix.charAt(Math.floor(Math.random() * com.Newgrounds.NewgroundsAPI.compression_radix.length));
                           _loc1_ = _loc1_ + 1;
                        }
                        if(com.Newgrounds.NewgroundsAPI.debug)
                        {
                           secure_params.session_id = "";
                        }
                        else
                        {
                           secure_params.session_id = com.Newgrounds.NewgroundsAPI.session_id;
                        }
                        secure_params.as_version = 2;
                        secure_params.user_email = com.Newgrounds.NewgroundsAPI.user_email;
                        secure_params.publisher_id = com.Newgrounds.NewgroundsAPI.publisher_id;
                        secure_params.seed = _loc2_;
                        secure_params.command_id = com.Newgrounds.NewgroundsAPI.getCommandID(command);
                        var _loc8_ = com.Newgrounds.MD5.calculate(_loc2_);
                        var _loc6_ = com.Newgrounds.RC4.encrypt(com.Newgrounds.JSON.encode(secure_params),com.Newgrounds.NewgroundsAPI.encryption_key);
                        var _loc7_ = _loc8_ + _loc6_;
                        unsecure_params.secure = com.Newgrounds.NewgroundsAPI.compressHex(_loc7_);
                        com.Newgrounds.NewgroundsAPI.sendCommand("securePacket",unsecure_params,false,files);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.sendCommand = function(command, params, open_browser, files)
                     {
                        var _loc12_;
                        if(!com.Newgrounds.NewgroundsAPI.connected and command != "connectMovie")
                        {
                           _loc12_ = "NewgroundsAPI." + command + "() - NewgroundsAPI.connectMovie() must be called before this command can be called" + "\n";
                           com.Newgrounds.NewgroundsAPI.fatalError(_loc12_,"connectMovie");
                        }
                        var _loc2_;
                        if(open_browser)
                        {
                           _loc2_ = new Object();
                        }
                        else
                        {
                           _loc2_ = new LoadVars();
                        }
                        _loc2_.command_id = com.Newgrounds.NewgroundsAPI.getCommandID(command);
                        _loc2_.tracker_id = com.Newgrounds.NewgroundsAPI.movie_id;
                        if(com.Newgrounds.NewgroundsAPI.debug)
                        {
                           _loc2_.debug = com.Newgrounds.NewgroundsAPI.debug;
                        }
                        if(command == "connectMovie" && com.Newgrounds.NewgroundsAPI.preload)
                        {
                           _loc2_.preload = 1;
                           if(com.Newgrounds.NewgroundsAPI.hasUserSession() or com.Newgrounds.NewgroundsAPI.debug)
                           {
                              _loc2_.publisher_id = com.Newgrounds.NewgroundsAPI.publisher_id;
                           }
                        }
                        if(params)
                        {
                           for(var _loc9_ in params)
                           {
                              _loc2_[_loc9_] = params[_loc9_];
                           }
                        }
                        if(files)
                        {
                           for(_loc9_ in files)
                           {
                              _loc2_[_loc9_] = files[_loc9_];
                           }
                        }
                        com.Newgrounds.NewgroundsAPI.echo("OUTPUT: \r" + com.Newgrounds.JSON.encode(_loc2_) + "\n");
                        var _loc7_;
                        var _loc10_;
                        var _loc6_;
                        if(open_browser)
                        {
                           _loc7_ = com.Newgrounds.NewgroundsAPI.GATEWAY_URL + "?seed=" + Math.random();
                           for(_loc9_ in _loc2_)
                           {
                              _loc7_ += "&" + escape(_loc9_) + "=" + escape(_loc2_[_loc9_]);
                           }
                           getURL(_loc7_,"_blank");
                           _loc2_.removeMovieClip();
                        }
                        else
                        {
                           _loc10_ = new LoadVars();
                           _loc10_.remember_command_id = _loc2_.command_id;
                           _loc10_.onData = function(data)
                           {
                              com.Newgrounds.NewgroundsAPI.echo("INPUT: \r" + data + "\n");
                              var _loc2_;
                              if(data)
                              {
                                 _loc2_ = com.Newgrounds.JSON.decode(data);
                              }
                              else
                              {
                                 _loc2_ = {success:false};
                              }
                              var _loc4_;
                              if(!_loc2_.success)
                              {
                                 if(!_loc2_.error_code && !_loc2_.error_msg)
                                 {
                                    _loc2_.error_code = "CONNECTION_FAILED";
                                    _loc2_.error_msg = "Could not contact the API Gateway";
                                    _loc2_.command_id = this.remember_command_id;
                                 }
                                 _loc4_ = new com.Newgrounds.NewgroundsAPIError(_loc2_.error_code,_loc2_.error_msg);
                                 com.Newgrounds.NewgroundsAPI.sendError(_loc2_,_loc4_);
                              }
                              else
                              {
                                 com.Newgrounds.NewgroundsAPI.doEvent(_loc2_);
                              }
                           };
                           _loc6_ = new Array();
                           for(var _loc8_ in _loc2_)
                           {
                              _loc6_.push(_loc8_ + "=" + escape(_loc2_[_loc8_]));
                           }
                           com.Newgrounds.NewgroundsAPI.echo("POST " + com.Newgrounds.NewgroundsAPI.GATEWAY_URL + "?" + _loc6_.join("&"));
                           _loc2_.sendAndLoad(com.Newgrounds.NewgroundsAPI.GATEWAY_URL + "?seed=" + Math.random(),_loc10_,"POST");
                           com.Newgrounds.NewgroundsAPI.last_command = _loc2_.command_id;
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.renderAd = function(target)
                     {
                        if(com.Newgrounds.NewgroundsAPI.ad_swf_url)
                        {
                           target.background = target.createEmptyMovieClip("background",100);
                           target.background.beginFill(0);
                           target.background.moveTo(0,0);
                           target.background.lineTo(300,0);
                           target.background.lineTo(300,250);
                           target.background.lineTo(0,250);
                           target.background.lineTo(0,0);
                           target.background.endFill();
                           target.mask = target.createEmptyMovieClip("mask",101);
                           target.mask.beginFill(0);
                           target.mask.moveTo(0,0);
                           target.mask.lineTo(300,0);
                           target.mask.lineTo(300,250);
                           target.mask.lineTo(0,250);
                           target.mask.lineTo(0,0);
                           target.mask.endFill();
                           target.clip = target.createEmptyMovieClip("clip",102);
                           target.clip.ad = target.clip.createEmptyMovieClip("ad",100);
                           target.clip.setMask(target.mask);
                           loadMovie(com.Newgrounds.NewgroundsAPI.ad_swf_url,target.clip.ad);
                           com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.AD_ATTACHED,true,null,target);
                        }
                        else
                        {
                           com.Newgrounds.NewgroundsAPI.callListener(com.Newgrounds.NewgroundsAPI.events.AD_ATTACHED,false,new com.Newgrounds.NewgroundsAPIError("FLASH_ADS_NOT_APPROVED","Unable to render ad"));
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.attachFlashAd = function(target)
                     {
                        System.security.allowDomain("https://server.cpmstar.com");
                        System.security.allowDomain("https://www.cpmstar.com");
                        System.security.allowDomain("https://server.cpmstar.com");
                        System.security.allowDomain("https://www.cpmstar.com");
                        System.security.allowInsecureDomain("https://server.cpmstar.com");
                        System.security.allowInsecureDomain("https://www.cpmstar.com");
                        System.security.allowInsecureDomain("https://server.cpmstar.com");
                        System.security.allowInsecureDomain("https://www.cpmstar.com");
                        var _loc1_;
                        if(com.Newgrounds.NewgroundsAPI.checkAdFlood())
                        {
                           com.Newgrounds.NewgroundsAPI.ad_swf_url = null;
                        }
                        else if(com.Newgrounds.NewgroundsAPI.checkAdCache())
                        {
                           com.Newgrounds.NewgroundsAPI.reportNewAsset();
                           _loc1_ = new LoadVars();
                           _loc1_.onData = function(data)
                           {
                              if(data)
                              {
                                 com.Newgrounds.NewgroundsAPI.ad_swf_url = data;
                              }
                              else
                              {
                                 com.Newgrounds.NewgroundsAPI.ad_swf_url = null;
                              }
                              com.Newgrounds.NewgroundsAPI.reportAssetLoaded();
                              com.Newgrounds.NewgroundsAPI.renderAd(target);
                           };
                           if(com.Newgrounds.NewgroundsAPI.ad_url.indexOf("?") > -1)
                           {
                              _loc1_.load(com.Newgrounds.NewgroundsAPI.ad_url + "&random=" + Math.random());
                           }
                           else
                           {
                              _loc1_.load(com.Newgrounds.NewgroundsAPI.ad_url + "?random=" + Math.random());
                           }
                           if(!com.Newgrounds.NewgroundsAPI.ad_warning)
                           {
                              com.Newgrounds.NewgroundsAPI.ad_warning = true;
                              com.Newgrounds.NewgroundsAPI.sendMessage("You may get a security sandbox violation from this ad.  This is nothing to worry about!");
                           }
                        }
                        else if(com.Newgrounds.NewgroundsAPI.ad_swf_url)
                        {
                           com.Newgrounds.NewgroundsAPI.renderAd(target);
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.checkAdFlood = function()
                     {
                        if(!com.Newgrounds.NewgroundsAPI.ad_url)
                        {
                           return false;
                        }
                        var _loc2_ = new Date();
                        var _loc1_ = _loc2_.getTime();
                        if(_loc1_ >= com.Newgrounds.NewgroundsAPI.ad_flood)
                        {
                           if(_loc1_ - com.Newgrounds.NewgroundsAPI.ad_flood <= 1000)
                           {
                              com.Newgrounds.NewgroundsAPI.ad_flood = _loc1_;
                              com.Newgrounds.NewgroundsAPI.sendWarning("This movie is attempting to load multiple ads at too high of a frequency; you may have a bad preloader loop.");
                              return true;
                           }
                           com.Newgrounds.NewgroundsAPI.ad_flood = _loc1_ + 1000;
                        }
                        return false;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.checkAdCache = function()
                     {
                        if(!com.Newgrounds.NewgroundsAPI.ad_url)
                        {
                           return false;
                        }
                        var _loc2_ = new Date();
                        var _loc1_ = _loc2_.getTime();
                        if(_loc1_ >= com.Newgrounds.NewgroundsAPI.ad_url_cache)
                        {
                           com.Newgrounds.NewgroundsAPI.ad_url_cache = _loc1_ + 300000;
                           return true;
                        }
                        return false;
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.sendMessage = function(m, r)
                     {
                        var _loc1_ = "[NewgroundsAPI] :: " + m;
                        if(r)
                        {
                           return _loc1_;
                        }
                        trace(_loc1_);
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.echo = function(m)
                     {
                        if(com.Newgrounds.NewgroundsAPI.do_echo)
                        {
                           trace(m);
                        }
                     };
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.do_echo = false;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.GATEWAY_URL = "https://www.ngads.com/gateway_v2.php";
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.AD_TERMS_URL = "https://www.newgrounds.com/wiki/flashads/terms/";
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.COMMANDS_WIKI_URL = "https://www.newgrounds.com/wiki/flashapi/commands/";
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.LOCAL_HOST = "localhost";
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.PREVIEW_HOSTS = new Array(com.Newgrounds.NewgroundsAPI.LOCAL_HOST);
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.ad_url_cache = 0;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.ad_flood = 0;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.ad_warning = false;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.save_file = null;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.medals = null;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.score_page_counts = new Object();
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.compression_radix = "/g8236klvBQ#&|;Zb*7CEA59%s`Oue1wziFp$rDVY@TKxUPWytSaGHJ>dmoMR^<0~4qNLhc(I+fjn)X";
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.compressor = new com.Newgrounds.BaseN(com.Newgrounds.NewgroundsAPI.compression_radix);
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.errors = com.Newgrounds.NewgroundsAPIError.init_codes();
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.sharedObjects = new Object();
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.preload = false;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.preload_items = 0;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.preload_items_loaded = 0;
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.events = {MOVIE_CONNECTED:1,ADS_APPROVED:2,AD_ATTACHED:3,HOST_BLOCKED:4,NEW_VERSION_AVAILABLE:5,EVENT_LOGGED:6,SCORE_POSTED:7,SCORES_LOADED:8,UNLOCK_MEDAL:9,MEDAL_UNLOCKED:10,MEDALS_LOADED:11,FILE_PRIVS_LOADED:12,FILE_SAVED:13};
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.listeners = com.Newgrounds.NewgroundsAPI.setDefaultListeners();
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.periods = com.Newgrounds.NewgroundsAPI.getPeriodAliases();
                     com.Newgrounds.NewgroundsAPI = function()
                     {
                     }.period_aliases = {t:{name:"Today",alias:"TODAY"},p:{name:"Yesterday",alias:"YESTERDAY"},w:{name:"This Week",alias:"THIS_WEEK"},m:{name:"This Month",alias:"THIS_MONTH"},y:{name:"This Year",alias:"THIS_YEAR"},a:{name:"All-Time",alias:"ALL_TIME"}};
                     §§push(ASSetPropFlags(com.Newgrounds.NewgroundsAPI.prototype,null,1));
                  }
                  §§pop();
                  break;
               }
               if(eval("\x01") == 957)
               {
                  set("\x01",eval("\x01") - 957);
               }
               break;
            }
            set("\x01",eval("\x01") - 465);
         }
      }
   }
}
