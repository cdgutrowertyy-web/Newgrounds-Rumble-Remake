if(this.pointValue >= 10)
{
   tens.gotoAndStop(Math.floor(this.pointValue / 10));
   ones.gotoAndStop(Math.round((this.pointValue - 1) % 10) + 1);
}
else
{
   tens.gotoAndStop(11);
   ones._x -= ones._width / 2;
   ones.gotoAndStop(Math.round(this.pointValue));
}
if(this.pointValue >= 5)
{
   this._xscale = 100 + (this.pointValue - 5);
}
else
{
   this._xscale = 50 + this.pointValue * 10;
}
this._yscale = this._xscale;
