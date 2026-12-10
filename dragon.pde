 class Dragon extends Enermy

{
 
Twilight target;


  Dragon(float x, float y,Twilight target )
  {
    super(x, y);
    this.speedX = (float) random(0, 0.7);
    this.speedY = (float) random(0, 0.7);
this.target = target;
 
    img= loadImage("000.png");
    img1= loadImage("001.png");
    img2= loadImage("002.png");
    img3= loadImage("003.png");
    img4= loadImage("004.png");
    
    img5=loadImage("005.png");
    img6=loadImage("006.png");
    img7=loadImage("007.png");
    img8=loadImage("008.png");
   // img9=loadImage("009.png");
  


deathRight = new PImage[]{
 loadImage("0012.png"),
 loadImage("0013.png"),
 loadImage("0014.png"),
 loadImage("0015.png"),
loadImage("0016.png"),
loadImage("0017.png"),
 loadImage("0018.png"),
loadImage("0019.png"),
loadImage("0020.png"),
 loadImage("0021.png")
};
deathLeft = new PImage[] {
    loadImage("0001.png"),
    loadImage("0002.png"),
  loadImage("0003.png"),
    loadImage("0004.png"),
    loadImage("0005.png"),
   loadImage("0006.png"),
   loadImage("0007.png"),
    loadImage("0008.png"),
    loadImage("0009.png"),
    loadImage("0010.png")
  };
  
  //<>//
  }
    
  
  @Override
  void display(){
    if (dead) return;
    
    if(dying){ 
      deathDisplay();
    } else{
      
      normalDisplay();
    }
  }
  
  void normalDisplay()
  {
  
    if (x<=400) {
     if (imageCounter >=0 && imageCounter <10)  
        image(img1, x, y);
      else  if (imageCounter >=0 && imageCounter <20)
        image(img2, x, y);
      else  if (imageCounter >=0 && imageCounter <30)
        image(img3, x, y);
      else if (imageCounter >=0 && imageCounter <40)
        image(img4, x, y);

      imageCounter = imageCounter +1;//increase counter
      if (imageCounter >=40)
        imageCounter =0; //go back to start image
    }
    if (x>=400) {
      if (imageCounter >=0 && imageCounter <10)  
        image(img5, x, y);
      else  if (imageCounter >=0 && imageCounter <20)  
        image(img6, x, y);
      else  if (imageCounter >=0 && imageCounter <30)
        image(img7, x, y);
      else if (imageCounter >=0 && imageCounter <40)
        image(img8, x, y);
      imageCounter = imageCounter +1;//increase counter
      if (imageCounter >=40)
        imageCounter =0; //go back to start image
        
      
    }
   
  }//end of display

void startDeath() {
  dying = true;
  deathFrame = 0;
  frameCount = 0;
   
}


  void deathDisplay()
  {
     frameCount++;
 
 PImage[] currentDeath;
if(comeFromLeft){
  currentDeath = deathLeft;
}else
{
 currentDeath = deathRight; 
}

  if (deathFrame <currentDeath.length) {
    image(currentDeath[deathFrame], x, y);
    
    if (frameCount % 3 == 0) {
  deathFrame++;
 
}
  } else {
    dead = true; // animation finished
  
}
  }
  

  @Override
    void move()
  {
    if(dying){
      return;
    }
      
     if (x<target.x)
    {
      x = x+speedX;
      comeFromLeft = false;//moving right
    }else{
      comeFromLeft =true;
    }

    if (x>target.x)
    {
      x = x-speedX;
    }


    if (y< target.y)
    {
      y = y+speedY;
    }
    if (y>target.y)
    {
      y = y-speedY;
    }
    
  }
 
  //void moveTowards() {
  //  // OPTIONAL helper method
  //}

  @Override
  void updated()
  {
        display();
          move();
  }
}
