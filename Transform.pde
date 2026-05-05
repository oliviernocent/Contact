static class Transform {
  private static float[] projPoint = new float[3];
  private static float[] worldPoint = new float[3];

  static PVector fromProjectiveToRealWorld(SimpleOpenNI  kinect, PVector p) {
    projPoint[0] = p.x;
    projPoint[1] = p.y;
    projPoint[2] = p.z;
   
    kinect.convertProjectiveToRealWorld(projPoint, worldPoint);
    
    return new PVector(worldPoint[0], worldPoint[1], worldPoint[2]);
  }

  static PVector fromRealToProjectiveWorld(SimpleOpenNI  kinect, PVector p) {
    worldPoint[0] = p.x;
    worldPoint[1] = p.y;
    worldPoint[2] = p.z;
   
    kinect.convertRealWorldToProjective(worldPoint, projPoint);
    
    return new PVector(projPoint[0], projPoint[1], projPoint[2]); 
  }
}
