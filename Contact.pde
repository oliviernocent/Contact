import ddf.minim.*;
import ddf.minim.ugens.*;

import SimpleOpenNI.*;

SimpleOpenNI       kinect;
VideoStream        videoStream;
ArrayList<Integer> trackedUsers;

PImage background;

final int IDLE    = 0;
final int MELODY  = 1;
final int PLAY    = 2;
final int SUCCESS = 3;
final int REWARD  = 4;

int state = IDLE;
int level = 1;

PFont big;

void setup() {
  kinect = new SimpleOpenNI(this);

  videoStream = new VideoStream(kinect, SimpleOpenNI.NODE_DEPTH |
                                        SimpleOpenNI.NODE_SCENE |
                                        SimpleOpenNI.NODE_USER, true);
  
  trackedUsers = new ArrayList<Integer>();

  initSampleSounds();
  initUsers();
 
  background = loadImage("img/landscape.jpg"); 
  big        = createFont ("Arial", width/5, true);

  frameRate(30);
  size(1280,800);
  randomSeed(minute()+second());
}

void draw_text(String message, Rectangle r) {
  fill (0);
  textFont (big);
  textAlign (CENTER);
  text (message, r.x + r.width / 2, r.y + r.height / 2);
  fill (255);
  text (message, r.x + r.width / 2 - 8, r.y + r.height / 2 - 8);
}

void draw_idle (Rectangle r) {
  trackedUsers.clear();
  int[] userList = kinect.getUsers();
  for(int i=0; i<userList.length; i++)
    if(kinect.isTrackingSkeleton(userList[i])) {
      trackedUsers.add(userList[i]-1);
    }    
  
  soundtrack.playIntro();
  draw_text("CONTACT", r);
  draw_icons(r);
}

void draw_icons(Rectangle r) {
  for(int i=0; i<trackedUsers.size(); i++)
    user[trackedUsers.get(i)].draw_icon(i, r);

}

void draw_users(Rectangle r) {
  for(int i=0; i<trackedUsers.size(); i++) {
    User u = user[trackedUsers.get(i)];
    u.draw (r);
    if (u.checkHands())
      state = SUCCESS;
  }
}

void draw_melody(Rectangle r) {
  background(0);
  int p = melody.play();
  user[p/2].draw_melody(p % 2, r);
}

void draw_success(Rectangle r) {
  draw_text ("BRAVO", r);
}

void draw() {
  Rectangle r = new Rectangle (0, 0, width, height);
  
  // update
  kinect.update();
  
  image(background, 0, 0, width, height);

  switch (state)
  {
    case IDLE:
      draw_idle(r);
      break;
      
    case MELODY:
      draw_melody(r);
      break;
      
    case PLAY:
      draw_users(r);  
      break;
      
    case SUCCESS:
      draw_success(r);
      break;
      
    case REWARD:
      break;
  }
}

void keyPressed() {
  switch(key) {
    case 'q':
    case 'Q':
      exit ();
      return;
  }
  
  switch(state) {
    case IDLE:
      switch(key) {
        case ' ':
          melody = new Melody ();
          state = MELODY;
          break;
          
        case 'l':
        case 'L':
          ++level;
          break;  
      }
      break;

    case MELODY:
      switch(key) {
        case ' ':
          state = PLAY;
          break;
          
        case 'p':
        case 'P':
          melody.restart ();
          break;
      }
      break;
      
    case PLAY:
      switch(key) {
        case 'x':
        case 'X':
          state = IDLE;
          break;
          
        case 'p':
        case 'P':
          melody.restart ();
          state = MELODY;
          break;
      }
      break;
      
    case SUCCESS:
      switch(key) {
        case ' ':
          ++level;
          melody = new Melody ();
          state = MELODY;
          break;
      }
      break;
  }
}

// -----------------------------------------------------------------
// SimpleOpenNI events

void onNewUser(SimpleOpenNI curContext, int userId) {
  //println("onNewUser - userId: " + userId);
  //println("\tstart tracking skeleton");
  
  curContext.startTrackingSkeleton(userId);
}

void onLostUser(SimpleOpenNI curContext, int userId) {
  //println("onLostUser - userId: " + userId);
}

void onVisibleUser(SimpleOpenNI curContext, int userId) {
  //println("onVisibleUser - userId: " + userId);
}
