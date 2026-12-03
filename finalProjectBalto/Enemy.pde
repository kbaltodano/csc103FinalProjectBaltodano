class Enemy{
  int x; 
  int y; 
  int w; 
  int ySpeed;
    Enemy(int X, int startingY, int D, int startingYSpeed){
    x = X; 
    y = startingY; 
    w = D; 
    ySpeed = startingYSpeed;
}
void move(){
  //controls the speed of the tracks 
 y += ySpeed;
}
void wallDetect(){
  //tells each individual track when to reset
  if (y+w >= height ){
  y = 0;
  int randNum =  int(random(0, 3)); 
  if(randNum == 0){
    x = 100;
  }
    if(randNum == 1){
    x = 300;
  }
    if(randNum == 2){
    x = 500;
  }
    }
  }
}

  
  
  
  
  
  
