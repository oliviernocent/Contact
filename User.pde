import java.awt.Rectangle;

User[] user = new User[8];

void initUsers() {
  user[0] = new User(1, color(0, 197, 217),  "img/mr.turquoise.png"); // Mr Turquoise
  user[1] = new User(2, color(0, 188, 80),   "img/mr.green.png");     // Mr Green
  user[2] = new User(3, color(255, 75, 49),  "img/mr.orange.png");    // Mr Orange
  user[3] = new User(4, color(150, 96, 165), "img/mr.purple.png");    // Mr Purple
  
  user[4] = new User(5, color(0, 117, 184),  "img/mr.blue.png");      // Mr Blue 
  user[5] = new User(6, color(255, 184, 61), "img/mr.yellow.png");    // Mr Yellow
  user[6] = new User(7, color(255, 0, 106),  "img/mr.pink.png");      // Mr Pink
  user[7] = new User(8, color(168, 41, 141), "img/mr.purple2.png");   // Mr Purple 2 
}

class User {
  private int     _id;
  private color   _color;
  private PImage  _face;
  private boolean _prevLowRight;
  private boolean _prevLowLeft;
  
  User(int id, color c, String imageName) {
    _id    = id;
    _color = c;
    _face  = loadImage(imageName);

    _prevLowRight = true;
    _prevLowLeft  = true;
  }
  
  void draw_icon(int k, Rectangle r) {
    int h = r.width / 16;
    int m = r.width / 64;
    image (_face, m + k * (m + h), r.height - (h + m), h, h);
  }

  void draw_melody(int hand, Rectangle r) {
    int w = r.width / 3;
    image (_face, r.x + r.width * (1 + 2*hand) / 4 - w / 2, r.y + r.height / 2 - w / 2, w, w);
  }
  
  private PVector joint(int name, Rectangle r) {
    PVector p0 = new PVector();
    /*float   confidence = */kinect.getJointPositionSkeleton (_id, name, p0);
    PVector p1 = Transform.fromRealToProjectiveWorld (kinect, p0);    
    float   x2 = map(p1.x, 0, kinect.depthWidth(), r.x + r.width, r.x); // Mirror effect: swap x+w and x
    float   y2 = map(p1.y, 0, kinect.depthHeight(), r.y, r.y + r.height);
    return new PVector (x2, y2);
  }
  
  void draw(Rectangle r) {  
    PVector head = joint(SimpleOpenNI.SKEL_HEAD, r);
    PVector foot = joint (SimpleOpenNI.SKEL_RIGHT_FOOT, r);

    float s = (foot.y-head.y)*180/800;
    
    stroke(_color);
    strokeWeight(s/4);

    drawSkeleton(r);

    image(_face, head.x-s*0.5, head.y-s*0.75, s, s);  
  }
  
  boolean checkHands() {
    PVector neck = new PVector();
    /*float   confidence = */kinect.getJointPositionSkeleton(_id, SimpleOpenNI.SKEL_NECK, neck);
  
    PVector left_hand = new PVector();
    /*confidence = */kinect.getJointPositionSkeleton(_id, SimpleOpenNI.SKEL_LEFT_HAND, left_hand);
    
    if ((left_hand.y>neck.y) && _prevLowLeft) {
      int sampleIndex = (_id-1)*2+1;
      
      sample[sampleIndex].rewind();
      sample[sampleIndex].play();      
      _prevLowLeft = false;
      
      return recordSound (sampleIndex);      
    }
  
    if ((left_hand.y<neck.y) && !_prevLowLeft) { _prevLowLeft = true; }
    
    PVector right_hand = new PVector();
    /*confidence = */kinect.getJointPositionSkeleton(_id, SimpleOpenNI.SKEL_RIGHT_HAND, right_hand);
  
    if ((right_hand.y>neck.y) && _prevLowRight) {
      int sampleIndex = (_id-1)*2;

      sample[sampleIndex].rewind();
      sample[sampleIndex].play();
      _prevLowRight = false;
      
      return recordSound (sampleIndex);      
    }
  
    if ((right_hand.y<neck.y) && !_prevLowRight) { _prevLowRight = true; }
    
    return false;
  }

  private void drawSkeleton(Rectangle r) {
    drawLimb(SimpleOpenNI.SKEL_HEAD, SimpleOpenNI.SKEL_NECK, r);
  
    drawLimb(SimpleOpenNI.SKEL_NECK, SimpleOpenNI.SKEL_LEFT_SHOULDER, r);
    drawLimb(SimpleOpenNI.SKEL_LEFT_SHOULDER, SimpleOpenNI.SKEL_LEFT_ELBOW, r);
    drawLimb(SimpleOpenNI.SKEL_LEFT_ELBOW, SimpleOpenNI.SKEL_LEFT_HAND, r);
  
    drawLimb(SimpleOpenNI.SKEL_NECK, SimpleOpenNI.SKEL_RIGHT_SHOULDER, r);
    drawLimb(SimpleOpenNI.SKEL_RIGHT_SHOULDER, SimpleOpenNI.SKEL_RIGHT_ELBOW, r);
    drawLimb(SimpleOpenNI.SKEL_RIGHT_ELBOW, SimpleOpenNI.SKEL_RIGHT_HAND, r);
  
    drawLimb(SimpleOpenNI.SKEL_LEFT_SHOULDER, SimpleOpenNI.SKEL_TORSO, r);
    drawLimb(SimpleOpenNI.SKEL_RIGHT_SHOULDER, SimpleOpenNI.SKEL_TORSO, r);
  
    drawLimb(SimpleOpenNI.SKEL_TORSO, SimpleOpenNI.SKEL_LEFT_HIP, r);
    drawLimb(SimpleOpenNI.SKEL_LEFT_HIP, SimpleOpenNI.SKEL_LEFT_KNEE, r);
    drawLimb(SimpleOpenNI.SKEL_LEFT_KNEE, SimpleOpenNI.SKEL_LEFT_FOOT, r);
  
    drawLimb(SimpleOpenNI.SKEL_TORSO, SimpleOpenNI.SKEL_RIGHT_HIP, r);
    drawLimb(SimpleOpenNI.SKEL_RIGHT_HIP, SimpleOpenNI.SKEL_RIGHT_KNEE, r);
    drawLimb(SimpleOpenNI.SKEL_RIGHT_KNEE, SimpleOpenNI.SKEL_RIGHT_FOOT, r);  
  
    drawTorso(r);  
  }
  
  private void drawLimb(int jointType1, int jointType2, Rectangle r) {
    PVector p1 = joint (jointType1, r);
    PVector p2 = joint (jointType2, r);
  
    line (p1.x, p1.y, p2.x, p2.y);  
  }
  
  private void drawTorso_vertex(int name, Rectangle r) {
    PVector p = joint (name, r);
    vertex (p.x, p.y);
  }
  
  private void drawTorso(Rectangle r) {
    fill(_color);
  
    beginShape();
    drawTorso_vertex (SimpleOpenNI.SKEL_NECK, r);
    drawTorso_vertex (SimpleOpenNI.SKEL_RIGHT_SHOULDER, r);
    drawTorso_vertex (SimpleOpenNI.SKEL_RIGHT_HIP, r);
    drawTorso_vertex (SimpleOpenNI.SKEL_LEFT_HIP, r);
    drawTorso_vertex (SimpleOpenNI.SKEL_LEFT_SHOULDER, r);
    endShape(CLOSE);
  }

  private void drawSilhouette(int x, int y, int w, int h) {
    fill(_color);
    noStroke();
  
    int[] usersPixels = kinect.userMap();
    
    for (int yy=0; yy<kinect.depthHeight(); yy+=10)
      for (int xx=0; xx<kinect.depthWidth(); xx+=10)
        if (usersPixels[yy*kinect.depthWidth()+xx] == _id) {
          float cx = map(xx, 0, kinect.depthWidth(), x+w, x);  // Mirror effect: swap x+w and x
          float cy = map(yy, 0, kinect.depthHeight(), y, y+h);
          ellipse(cx, cy, 15, 15);
        }
  }
} 
  
