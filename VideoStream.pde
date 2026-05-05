/**
 * The VideoStream class provides an abstraction layer to
 * deal with a RGB+D video stream. The stream can
 * either be constructed from a recording (ONI file format)
 * or from the live video stream coming from the Kinect
 * camera. 
 *
 * @author  Olivier Nocent (olivier.nocent@univ-reims.fr)
 *
 */  
class VideoStream {
  /**
   * Constructs a VideoStream object from an ONI file.
   *
   * @param kinect   SimpleOpenNI context
   * @param fileName name of the input ONI file
   *
   */
  VideoStream(SimpleOpenNI kinect, String fileName) {
    if (kinect.openFileRecording(fileName) == false) {
      println("ERROR: can't find recording \"" + fileName + "\" in the data folder!");
      exit();
    }
  }
  
  /**
   * Constructs a VideoStream object from the live video stream.
   *
   * @param kinect SimpleOpenNI context
   * @param nodes  video sources to enable. Available nodes are:
   *               SimpleOpenNI.NODE_DEPTH, SimpleOpenNI.NODE_IMAGE, SimpleOpenNI.NODE_IR 
   *
   */
  VideoStream(SimpleOpenNI kinect, int nodes, boolean mirror) {
    if(kinect.isInit() == false) {
       println("ERROR: can't init SimpleOpenNI!"); 
       exit();
    }

    if ( (nodes & SimpleOpenNI.NODE_DEPTH) != 0 )
      if (kinect.enableDepth() == false) {
         println("ERROR: can't open the depthMap!"); 
         exit();
      }
  
    if ( (nodes & SimpleOpenNI.NODE_IMAGE) != 0 ) {
      if (kinect.enableRGB() == false) {
         println("ERROR: Can't open the rgbMap!"); 
         exit();
      }

      // Aligns the depth map with the RGB map.
      kinect.alternativeViewPointDepthToImage();
    }
    
    if ( (nodes & SimpleOpenNI.NODE_IR) != 0 )
      if (kinect.enableIR() == false) {
        println("ERROR: can't open the irMap!"); 
        exit();
      }
      
    if ( (nodes & SimpleOpenNI.NODE_USER) != 0 )
      if (kinect.enableUser() == false) {
        println("ERROR: can't enable user tracking!"); 
        exit();
      }
      
    kinect.setMirror(mirror);
  }
}
