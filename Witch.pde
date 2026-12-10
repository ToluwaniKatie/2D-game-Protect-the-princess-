class Witch extends Enermy
{

  Witch(float x, float y) {
    super(x, y);
    img = loadImage("01.png");
    img1 = loadImage("04.png");
    img.resize(60, 60);
    img1.resize(60, 60);
    speedX = 1;
    speedY = 1;
  }

  @Override
  void display() {
    
    
    if (imageCounter >= 0 && imageCounter < 10)
      image(img, x, y);
    else if (imageCounter >= 10 && imageCounter < 20)
      image(img1, x, y);
    else if (imageCounter >= 20 && imageCounter < 30)
      image(img, x, y);
    else if (imageCounter >= 30 && imageCounter < 40)
      image(img1, x, y);

    imageCounter++;
    if (imageCounter >= 40)
      imageCounter = 0;
  }

  @Override
  void move() {
    x = x + speedX;
    y = y + speedY;

    if (x > width || x < 0) {
      speedX = -speedX;
    }

    if (y > height || y < 0) {
      speedY = -speedY;
    }
  }

  @Override
  void updated() {
    display();
    move();
  }

  boolean touch() {
    if (dist(this.x, this.y, mouseX, mouseY) < 60) {
      
      return true;
    }
    return false;
  }
}
