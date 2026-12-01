class Spaceship extends Floater  
{   
    public Spaceship (){
      myXspeed = 0;
      myYspeed = 0;
      myPointDirection = (int)(Math.random()*360);
      myCenterX = 250;
      myCenterY = 250;
      corners = 4;
      xCorners = new int []{-8,16,-8,-2};
      yCorners = new int []{-8,0,8,0};
      myColor = color(131,0,92);
      
    }//end spaceship
    public void hyperspace (){
       myXspeed = 0;
       myYspeed = 0;
       myCenterX = (int)(Math.random()*width);
       myCenterY = (int)(Math.random()*height);
       myPointDirection = (int)(Math.random()*360);
       
    }//end hyperspace
      
  public double getX () {return  myCenterX;}
  public double getY () {return  myCenterY;} 
  public double getXspeed (){return myXspeed;}
  public double getYspeed () {return myYspeed;}
  public double getPointDirection(){return myPointDirection;}
  
}//end extend
