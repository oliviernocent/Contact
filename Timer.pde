/**
 * The Timer class represents a simple clock.
 *
 * @author  Olivier Nocent (olivier.nocent@univ-reims.fr)
 *
 */  
class Timer {
  /**
   * Number of milliseconds elapsed since the progam was started.
   */
  private int startTime;
  
  /**
   * Constructs a Timer object. It also starts the timer.
   *
   */
  Timer() {
    startTime = millis();
  }
  
  /**
   * Resets the timer.
   *
   */
  void reset() {
    startTime = millis();
  }
  
  /**
   * Returns the elapsed time since the timer was started.
   *
   * @return the elapsed time expressed in milliseconds
   *
   */
  int getElapsedTime() {
    return ( millis() - startTime );
  }
}
