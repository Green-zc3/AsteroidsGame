Spaceship ship;
Star [] sky = new Star [600];
ArrayList <Asteroid> b;
ArrayList <Bullet> pew = new ArrayList <Bullet> ();
float angle = 0;

public void setup() 
{
  size(500,500);
  
  ship = new Spaceship();
  
  for (int i = 0; i < sky.length; i++)
    sky [i] = new Star();
    
  b = new ArrayList <Asteroid>();
  for(int i = 0; i< 30; i++)
    b.add(new Asteroid());
}

public void draw() 
{
  
  background (15,0,11);
  
  for(int i = 0; i < sky.length; i++)
    sky [i].show();
    
    
   for (int i = 0; i< b.size(); i++) {
     b.get(i).move();
     b.get(i).show();
     float d = dist((float)ship.getX(), (float)ship.getY(), (float)b.get(i).getX(), (float)b.get(i).getY());
       if(d < 20){
         b.remove(i);
            i--;
       }
   }
   
   for(int i = 0; i<pew.size(); i++){
     pew.get(i).move();
     pew.get(i).show();
     //float d = dist((float)pew.getX(), (float)pew.getY(), (float)b.get(i).getX(), (float)b.get(i).getY());
     //  if(d < 20){
     //    b.remove(i);
      //      i--;
  //     }
   }
   
    ship.move();
    ship.show();
    
  
}

public void keyPressed ()
  {

    if(key == '1')//right
    {
       ship.turn(9);
    }
     if(key == '2')//left
    {
      ship.turn (-9);
    }
    
    if(key == '3')
    {
      ship.accelerate (0.8);
    }
    
     if (key == 'h')
    {
      ship.hyperspace();
    }
    
    if(key == '5')
     pew.add(new Bullet (ship));
    
  }//end key presss
