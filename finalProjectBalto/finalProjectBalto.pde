import processing.sound.*;
PImage backgroundImg;
PImage meteorImage;
PImage boneImage;
PImage[] rexiImage;
Animation rexiAnimation;
//score 
int score;
int timeTwo;
int startTime;
//files 
SoundFile music; 
//first set
Tracks track1;
Tracks track2; 
Tracks track3; 
//second set
Tracks track4;
Tracks track5; 
Tracks track6; 
//third set
Tracks track7;
Tracks track8; 
Tracks track9; 
//fourth set
Tracks track10;
Tracks track11; 
Tracks track12; 
//fifth set
Tracks track13;
Tracks track14; 
Tracks track15; 
//player
Player player1;
//enemy 
Enemy enemy1;
Enemy enemy2;
//bonus
int playerX = 300;
int enemyX =  int(random(0, 3));
int playerY = 600;
int enemyY =  800;
int state = 0;
void setup(){
  size(600, 800);
  rectMode(CENTER);
  //image
  imageMode(CENTER);
  backgroundImg = loadImage("desertBackground.jpg");
  backgroundImg.resize(600, 800);
  //meteor 
  meteorImage = loadImage("meteor.png");
  boneImage = loadImage("bone.png");
 int numRexiImage = 3; 
 rexiImage = new PImage[numRexiImage];
 for(int index = 0; index < numRexiImage; index++){
   rexiImage[index] = loadImage("rexi" + index + ".png");
 }
 rexiAnimation = new Animation(rexiImage, 0.15, 10.0);
  //sound 
  music = new SoundFile(this, "baltodanoGame.wav");
  //first row
  track1 = new Tracks(100, 0, 170, 30, 5, color(#4D4B4B));
  track2 = new Tracks(300, 0, 170, 30, 5, color(#4D4B4B));
  track3 = new Tracks(500, 0, 170, 30, 5, color(#4D4B4B));
  //second row
  track4 = new Tracks(100, 200, 170, 30, 5, color(#4D4B4B));
  track5 = new Tracks(300, 200, 170, 30, 5, color(#4D4B4B));
  track6 = new Tracks(500, 200, 170, 30, 5, color(#4D4B4B));
  //third row
  track7 = new Tracks(100, 400, 170, 30, 5, color(#4D4B4B));
  track8 = new Tracks(300, 400, 170, 30, 5, color(#4D4B4B));
  track9 = new Tracks(500, 400, 170, 30, 5, color(#4D4B4B));
  //fourth row
  track10 = new Tracks(100, 600, 170, 30, 5, color(#4D4B4B));
  track11 = new Tracks(300, 600, 170, 30, 5, color(#4D4B4B));
  track12 = new Tracks(500, 600, 170, 30, 5, color(#4D4B4B));
  //fifth row
  track13 = new Tracks(100, 800, 170, 30, 5, color(#4D4B4B));
  track14 = new Tracks(300, 800, 170, 30, 5, color(#4D4B4B));
  track15 = new Tracks(500, 800, 170, 30, 5, color(#4D4B4B));
  //player
  player1 = new Player(playerX, playerY - 50, 50);
  //enemy 
    if(enemyX == 0){
    enemyX = 100;
  }
    if(enemyX == 1){
    enemyX = 300;
  }
    if(enemyX == 2){
    enemyX = 500;
  }
  enemy1 = new Enemy(enemyX, enemyY, 100, 7);
  enemy2 = new Enemy(enemyX, 400, 100, 7);
}
void draw(){
    switch(state){
    case 0: 
    background(backgroundImg);
    textSize(35);
    fill(0, 0, 0);
    text();
    score = 0;
    timeTwo = 0;
    enemy1.ySpeed = 7;
    println(timeTwo);
    startTime = millis();
    break; 
    case 1: 
    
    timeTwo = millis(); 
  main();
  if(player1.pTop + 10 <= enemy1.y  && player1.x == enemy1.x){
    state = 2;
    enemy1.y = 800;
  }
  println(timeTwo);
  break;
  case 2: 
  background(backgroundImg);
  textSize(64);
  fill(0, 0, 0);
  text("Score", 430, 50);
  text(score, 450, 100);
  text("Oh No", 190, height/2 - 50);
  text("You Lost!", 170, height/2);
  text("Press'r' to try again!", 20, height/2 + 50);
  break;
}
}
void main(){
  //draws background
  background(backgroundImg);
  tracks();
  player();
  enemy();
  music();
  score();
}
void tracks(){
//draws tracks 1 - 5
tracksOneThroughFive();
//draws tracks 6 - 10
tracksSixThroughTen();
//draws tracks 11 - 15
tracksElevenThroughFifteen();
}
void tracksOneThroughFive(){
  //draws the first track
  track1.render();
  track1.move();
  track1.wallDetect();
  //draws the second track
  track2.render();
  track2.move();
  track2.wallDetect();
  //draws the thrid track
  track3.render();
  track3.move();
  track3.wallDetect(); 
  //draws the fourth track
  track4.render();
  track4.move();
  track4.wallDetect();
  //draws the fifth track
  track5.render();
  track5.move();
  track5.wallDetect();
}
void tracksSixThroughTen(){
  //draws the sixth track
  track6.render();
  track6.move();
  track6.wallDetect(); 
  //draws the seventh track
  track7.render();
  track7.move();
  track7.wallDetect();
  //draws the eigth track
  track8.render();
  track8.move();
  track8.wallDetect();
  //draws the nineth track
  track9.render();
  track9.move();
  track9.wallDetect(); 
  //draws the tenth track
  track10.render();
  track10.move();
  track10.wallDetect();
}
void tracksElevenThroughFifteen(){
  //draws the eleventh track
  track11.render();
  track11.move();
  track11.wallDetect();
  //draws the twelvth track
  track12.render();
  track12.move();
  track12.wallDetect(); 
  //draws the thirteenth track
  track13.render();
  track13.move();
  track13.wallDetect();
  //draws the fourteenth track
  track14.render();
  track14.move();
  track14.wallDetect();
  //draws the fifteenth track
  track15.render();
  track15.move();
  track15.wallDetect(); 
}
void player(){
  //key functions for player
  player1.move();
  player1.collison();
  rexiAnimation.display(player1.x, player1.y);
  rexiAnimation.isAnimating = true;
}
void enemy(){
  enemy1.move();
  enemy1.wallDetect();
  image(meteorImage, enemy1.x, enemy1.y, 100, 100);
  //enemy 2 is bonus bone
  enemy2.move();
  enemy2.wallDetect();
  image(boneImage, enemy2.x, enemy2.y, 100, 100);
  }
void keyPressed(){
  if(key == 'a'){
    player1.isMovingLeft =  true;
  }
    if(key == 'd'){
    player1.isMovingRight =  true;
  }
   if (key==' '){
    state = 1;
  }
  if (key=='r'){
    state = 0;
  }
}
void keyReleased(){
  if(key == 'a'){
    player1.isMovingLeft =  false;
  }
    if(key == 'd'){
    player1.isMovingRight = false;
  }
}
void music(){
  music.play();
  if(!music.isPlaying()){
    music.play();
  }
}
  void mousePressed(){
    rexiAnimation.isAnimating = true;
  }
  void state(){
    switch(state){
    case 0: 
    background(42);
    text("Press spacebar to start", width/2, height/2);
    startTime = millis();
    break; 
    }
  }
  void text(){
    text("Welcome! In this game you play", 20, 50);
    text("as a Dinosaur and your job is to", 20, 100);
    text("avoid the meteroite while collecting", 20, 150);
    text("as many bones as you can, but watch ", 20, 200);
    text("out, the longer you survive the faster", 20, 250);
    text("the meteorite will fall! Good luck!", 20, 300);
    text("Press space to start", 20, 350);
  }
  void score(){
    fill(0, 0, 0);
     textSize(64);
     text("Score", 430, 50);
     text(score, 450, 100);
     timeTwo = millis();
    if(player1.y - 25 <= enemy2.y && player1.x == enemy2.x){
      score += 100;
    }
     if (timeTwo-startTime < 10000){
      enemy1.ySpeed = 7;
    }
    if (timeTwo-startTime >= 10000){
      enemy1.ySpeed = 9;
    }
     if (timeTwo-startTime >= 20000){
      enemy1.ySpeed = 11;
    }
     if (timeTwo-startTime >= 30000){
      enemy1.ySpeed = 13;
    }
     if (timeTwo-startTime >= 40000){
      enemy1.ySpeed = 15;
    }
    if (timeTwo-startTime >= 50000){
      enemy1.ySpeed = 17;
    }
    if (timeTwo-startTime >= 60000){
      enemy1.ySpeed = 19;
    }
    if (timeTwo-startTime >= 65000){
      enemy1.ySpeed = 21;
    }
    if (timeTwo-startTime >= 70000){
      enemy1.ySpeed = 23;
    }
    if (timeTwo-startTime >= 75000){
      enemy1.ySpeed = 25;
    }
  }
