abstract class Characters 
{
  PImage img, img1,img2,img3,img4, img5,img6,img7,img8,img9;
float x, y;
  float speedX;
float speedY;
int imageCounter = 0;

Characters(float x, float y)  {
  this.x = x;
    this.y = y;
    
}
  abstract void display();
  abstract void move();
abstract void updated();
 
}
