Minim         minim;
AudioPlayer[] sample = new AudioPlayer[24];

ArrayList<Integer> soundBuffer;

Melody melody, soundtrack;

void initSampleSounds() {
  soundBuffer = new ArrayList<Integer>();

  minim = new Minim(this);

  sample[0] = minim.loadFile("audio/arabic/sample1.mp3");
  sample[1] = minim.loadFile("audio/standard/sample1.mp3");
  sample[2] = minim.loadFile("audio/strange/sample1.mp3");
  sample[3] = minim.loadFile("audio/arabic/sample2.mp3");

  sample[4] = minim.loadFile("audio/standard/sample2.mp3");
  sample[5] = minim.loadFile("audio/strange/sample2.mp3");
  sample[6] = minim.loadFile("audio/arabic/sample3.mp3");
  sample[7] = minim.loadFile("audio/standard/sample3.mp3");

  sample[8] = minim.loadFile("audio/strange/sample3.mp3");
  sample[9] = minim.loadFile("audio/arabic/sample4.mp3");
  sample[10] = minim.loadFile("audio/standard/sample4.mp3");
  sample[11] = minim.loadFile("audio/strange/sample4.mp3");

  sample[16] = minim.loadFile("audio/arabic/sample1.mp3");
  sample[17] = minim.loadFile("audio/standard/sample1.mp3");
  sample[18] = minim.loadFile("audio/strange/sample1.mp3");
  sample[19] = minim.loadFile("audio/arabic/sample2.mp3");

  sample[20] = minim.loadFile("audio/standard/sample2.mp3");
  sample[21] = minim.loadFile("audio/strange/sample2.mp3");
  sample[22] = minim.loadFile("audio/standard/sample3.mp3");
  sample[23] = minim.loadFile("audio/standard/sample4.mp3");

  sample[12] = minim.loadFile("audio/strange/sample1.mp3");
  sample[13] = minim.loadFile("audio/strange/sample2.mp3");
  sample[14] = minim.loadFile("audio/strange/sample3.mp3");
  sample[15] = minim.loadFile("audio/strange/sample4.mp3");
  
  soundtrack = new Melody();
  soundtrack.initIntro();
}

boolean recordSound(int soundIndex) {
  soundBuffer.add(soundIndex);
  
  for(int i=0; i<soundBuffer.size(); i++) {
    print(soundBuffer.get(i) + "  ");  
  }
  println("");
  
  return melody.match();
}

class Melody {
  private ArrayList<Integer> _sound;
  private int _lastPlayed;
  private Timer _timer;
  private int _duration;
  
  Melody() {
    _sound = new ArrayList<Integer>();
    _timer = new Timer();
    _lastPlayed = -1;
    _duration = 1000;

    update (level);
  }
  
  void update(int level) {
    _sound.clear();    
    soundBuffer.clear();
    
    if (trackedUsers.size()>0) {
      for (int l=0; l<2*level; l++) {
        int u = trackedUsers.get(int(random(trackedUsers.size())));
        int h = int(random(2));
        _sound.add(2*u+h);
      }
    }
  }
 
  void restart() {
    _lastPlayed = -1;
    _timer.reset ();
  }
  
  int play() {
    int t = _timer.getElapsedTime () / _duration;
    if (t >= _sound.size ()) return -1;
    
    int sound = _sound.get (t);
    if (t != _lastPlayed)
    {
      sample[sound].rewind ();
      sample[sound].play ();
      _lastPlayed = t;
    }  
    
    return sound;
  }
  
  void initIntro() {
    _sound.clear();
    for(int i=0; i<42; i++) _sound.add(int(random(15)));
  }
  
  int playIntro() {
    int t = _timer.getElapsedTime () / _duration;
    if (t >= _sound.size ()) { _timer.reset(); t=0; }
    
    int sound = _sound.get (t);
    if (t != _lastPlayed)
    {
      sample[sound].rewind ();
      sample[sound].play ();
      _lastPlayed = t;
    }  
    
    return sound;
  }

  boolean match() {
    if (soundBuffer.size()<_sound.size()) return false;
    
    for (int i=1; i<=_sound.size(); i++)
      if (soundBuffer.get(soundBuffer.size()-i) != _sound.get(_sound.size()-i)) return false;
      
    return true;
  }
}
