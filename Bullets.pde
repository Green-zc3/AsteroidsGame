class Bullet extends Floater{
  
  public Bullet (Spaceship ship){
    myCenterX = ship.getX();
    myCenterY = ship.getY();
    myXspeed = ship.getXspeed();
    myYspeed = ship.getYspeed();
    myPointDirection = ship.getPointDirection();
    accelerate(3);
    myColor = color(49,143,255);
   
  }//end constructers
  
  public void show(){
    fill(myColor);
    ellipse((float)myCenterX,(float)myCenterY,5,8);
    
  }//end show
  
  public double getX () {return  myCenterX;}
  public double getY () {return myCenterY;} 
  
}//end bullet class
