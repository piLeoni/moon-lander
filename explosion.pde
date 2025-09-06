
class explosion {
  float x, y, radius, alpha;
  boolean endXplosion =false;

  AudioPlayer explosion;

  explosion(float xpos, float ypos) {
    x = xpos;
    y = ypos;
    radius = 35;
    alpha =255;
    explosion = minim.loadFile("explosion.mp3");
    explosion.play(100);
  }
  
  void display() {
    pushMatrix();
    radius = radius * 1.25;
    alpha = alpha / 1.035;
    fill(color(255, 0, 0, alpha));
    noStroke();
    ellipse(x, y, radius, radius);
    popMatrix();

    if (alpha<1)
    {
      restart();
    }
  }
}

void restart()
{
  createLEM(width/2, -69, "outline.svg", "lem.png", 1000);
}

