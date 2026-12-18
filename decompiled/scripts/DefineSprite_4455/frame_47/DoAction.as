function member(num, arr)
{
   trace(arr);
   if(arr.length > 0)
   {
      for(srch in arr)
      {
         if(arr[srch] == num)
         {
            return srch;
         }
      }
   }
   return 0;
}
stop();
goAhead = false;
