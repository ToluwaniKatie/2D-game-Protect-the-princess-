 class Twilight extends Characters
{
 
 
 
  Twilight(float x, float y)
  {
    super(x,y);
    
    img1 = loadImage("Elfka-small.png");
    img1.resize(80, 140);
  }

  void display()
  {
    image(img1, x, y);
  }

@Override 
void move(){
}


  @Override
  void updated() {
    display();
    move();
  }

  boolean isHit(Dragon drag)
  {
    if (dist(this.x, this.y, drag.x, drag.y)<40)
    {
      return true;
    }
    return false;
  }

}
