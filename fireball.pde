 class Fireball extends Characters
{
  
  Fireball(float x, float y)
  {
    super(x,y);
    this.speedX = (float) random(2, 5);
    
    img1 = loadImage("Fire.png");
  }
 @Override
  void display()
  {
       x = mouseX - 70;
    y = mouseY; 
    image(img1, x, y);
  }

 //<>//
 @Override
 void move() {
 
  }
  
    @Override
  void updated() {
    move();      
    display();   
  }

  boolean hit(Dragon drag)
  {
; 
    
    if (!drag.dying && dist(x,y,drag.x, drag.y)<30)
    { 
      drag.startDeath();
      return true;
    }
    return false;
  }
}
