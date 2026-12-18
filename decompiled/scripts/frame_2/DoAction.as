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
