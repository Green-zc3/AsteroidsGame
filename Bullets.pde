class Bullet extends Floater{
  
  public Bullet (Spaceship ship){
    myCenterX = ship.getX();
    myCenterY = ship.getY();
    myXspeed = ship.getXspeed();
    myYspeed = ship.getYspeed();
    myPointDirection = ship.getPointDirection();
    accelerate(0.6);
  }//end constructers
  
  public void show(){
    
    ellipse((float)myCenterX,(float)myCenterY,10,10);
  }//end show
  
  
}//end bullet class
