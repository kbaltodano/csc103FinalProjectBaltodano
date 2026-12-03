class Tracks{
  int x; 
  int y; 
  int w; 
  int l;
  int ySpeed;
  color c;
  Tracks(int startingX, int startingY, int startingW, 
  int startingL, int startingYSpeed, color startingC){
    x = startingX; 
    y = startingY; 
    w = startingW; 
    l = startingL;
    ySpeed = startingYSpeed;
    c = startingC;
}
void render(){
  //renders the track and rails
  fill(c);
  rect(x, y, w, l);
  strokeWeight(5);
  line(x - w/2 , height, x - w/2, 0);
  line(x + w/2 , height, x + w/2, 0);
}
void move(){
  //controls the speed of the tracks 
  y += ySpeed;
}
void wallDetect(){
  //tells each individual track when to reset
  if (y+l/2 >= height )
  y = 0;
}
}
