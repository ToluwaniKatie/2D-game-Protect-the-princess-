abstract class Enermy 
{
  PImage img, img1,img2,img3,img4, img5,img6,img7,img8,img9,img10,img11,img12,img13,img14,img15,img16,img17,img18,
  img19, img20, img21, img22, img23, img24, img25, img26, img27, img28, img29,img30;
float x, y;
  float speedX;
float speedY;
int imageCounter = 0;
 boolean dying = false;
boolean dead = false;
boolean comeFromLeft ;
boolean comeFromRight ;
int deathFrame = 0;
PImage[] deathFrames ;
PImage[] deathRight;
PImage[] deathLeft;
int frameCount = 0;

Enermy(float x, float y)  {
  this.x = x;
    this.y = y;
      
}
  abstract void display();
  abstract void move();
abstract void updated();
 
}
