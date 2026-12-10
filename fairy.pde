 class Fairy 
{
  PImage img;
 
  Fairy()
  {
  
    img = loadImage("FairyA.png");
  
  }

  void display()
  {
     int  x = mouseX ;
   int  y = mouseY; 
    image(img, x, y);
    
  }
    void move() {
    }
        
  void updated() {
    display();
    move();
  }

} //end of class
