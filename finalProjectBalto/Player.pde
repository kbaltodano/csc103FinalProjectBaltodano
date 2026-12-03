class Player{
  int x; 
  int y; 
  int d;
  color c; 
  int pTop; 
  boolean isMovingLeft; 
  boolean isMovingRight; 
  int speed;
  Player(int startingX, int startingY, int startingD){
  x = startingX; 
  y = startingY; 
  d = startingD; 
  isMovingLeft = false; 
  isMovingRight = false; 
  speed = 10;
  pTop = startingY - startingD/2; 
  }
    void move(){
    if(isMovingLeft == true &&
        x == 500){
      x = 300;  
      isMovingLeft = false;
        }
         else if(isMovingLeft == true &&
        x == 300){
      x = 100; 
      isMovingLeft = false;
        }
      if(isMovingRight == true && 
        x == 100){
      x = 300; 
      isMovingRight = false;
        }
            else if(isMovingRight == true && 
        x == 300){
      x = 500; 
      isMovingRight = false;
        }
    }
void collison(){
  if(pTop - 25 <= enemy2.y  && x == enemy2.x){
    textSize(64);
    fill(255, 255, 255);
       text("Bonus!", 200, height/2);
    }
  }  
}
 
  
