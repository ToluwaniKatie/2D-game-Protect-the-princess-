PImage background; //<>// //<>// //<>//
PImage[]heartImages;

//declaring classes

ArrayList <Enermy> enermis = new ArrayList<Enermy>();
Twilight luna;// declare goal
Fireball fire;//declare hero attack
Fairy fairy;//declare hero
int bgx;
int score=0;
int maxHeart=  3;
int currentHeart=3;
boolean heartBeat = false;
boolean dragonLeft =false;
int heartAnimTimer=0;
int heartAnimDuration =30;
int wave=1;
int more;
int level =0;

//setup
void setup()
{
  size(800, 750);
  luna = new Twilight(400, 400); //allocating memory to goal
 
enermis.add(new Witch(random(width), random(height)));
  addDrag(5);//firse wave of dragons
String [] value =loadStrings("Score.txt");
if (value !=null && value.length>0)
{
  score = int (value[0]);
}
  fairy = new Fairy ();  //allocating memrory to fairy
  fire = new Fireball(luna.x, luna.y); // allocating memery to fairies fire attack

  background = loadImage("grass03.png"); //background
  background.resize(width, height);

  heartImages = new PImage[4];

  heartImages [0]= loadImage("0.png");
  heartImages[1] = loadImage("2.png");
  heartImages[2] = loadImage("4.png");
  heartImages[3] = loadImage("6.png");
}//end of setup

//draw
void draw()
{

  backgroundScreen();
  // Display score, live level on screen
  displayElement();

  // display
 
  luna.display();
  fairy.display();
  heart();

dragonLeft = false;
 
  



  // dragon attack

  for (int i = enermis.size()-1; i>= 0; i--)//loop
  {
    Enermy e = enermis.get(i);
    //display and move dragon
    e.updated();
    
    //fireball only hit the dragon
if (e instanceof Dragon){
  Dragon d = (Dragon) e;


    if (fire.hit(d) && !d.dying)//boolean of collision between fireball and dragon(enermy)
    {
      d.startDeath();// start death animation
    }
    if (e.dead) {
      enermis.remove(i);// remove dragon if collided
      score = score + 10;// increaase score by 10
      continue;
    }
    dragonLeft = true;

    // The goal and the enermy colliding- game over
    if (luna.isHit(d))//boolean of collision between goal and dragon(enermy)
    {
      e.display();
      gameOver();
      fill(0);
      text("The Dragon have killed the Princess", 400, 500);
      return;
    }
    }
if (e instanceof Witch){
  Witch w =(Witch) e;

    if (w.touch() && !heartBeat)//bololean of collsion between hero and enrmy 2
    {
      currentHeart --;
      if (currentHeart<0) currentHeart =0;


      e.display();
     
      luna.display();

      heartBeat = true;
      heartAnimTimer= heartAnimDuration;
      if (currentHeart==0)
      {
        gameOver();
        fill(190, 190, 0);
        text("The witch have killed the Fairy", 400, 500);
      }
    }
}
  }//for



  if (!dragonLeft && more<= 3){
      wave++;
      more=more + 1;
      level= level +1;
      addDrag(5 + wave);
    }
  

  if (heartBeat) {
    heartAnimTimer--;
    if (heartAnimTimer <= 0) {
      heartBeat = false;   // animation ends
    }
  }
  
}//end of draw



// background
void backgroundScreen()
{
  image(background, bgx, 0);
}


//add more dragons to the game
void addDrag(int amount) {
  for (int i = 0; i<amount; i++)
  {
    enermis.add(new Dragon(random(width), random(height),luna));
  }
}



//if the game is over
void gameOver() {
  backgroundScreen();
  fairy.display();//display the hero
for (Enermy e : enermis){
  e.display();
  }
  textAlign(CENTER);
  textSize(30);
  fill(0, 0, 255);
  text("Game over", width/2, height/2);//display message
  fill(255,0,0);
  text ("The high score was " + score, 400,450);
  noLoop();//Stop the game
}


//Fairy live
void heart(
  ) {
  image(heartImages[currentHeart], 700, 20);
}
void displayElement() {
  textSize(16);
  text("score :" + score, 50, 30);//text to display score
  textSize(18);
  textAlign(CENTER);
  text("Level " + level, 400, 30);
}

// event
void mouseClicked()
{
  fire.display();  //shoes the fire attack
  fire.move();
}//end of mouseclicked
