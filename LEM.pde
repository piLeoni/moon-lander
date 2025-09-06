
class LEM extends FPoly {
  RShape outline; 
  AudioPlayer mainEngine;
  AudioPlayer reactionControl;
  AudioPlayer eagleHasLanded;
  PImage lemImage;
  float w = 80;
  float h = 80;  
  float fuel;

  float criticalSpeed = 15;
  float trottle = 0;
  int jetPowerDefault = 2;
  boolean jetLeftDisplay = false;
  boolean jetRightDisplay = false;
  boolean moduleDestroy = false;
  boolean safeContact = false;
  boolean moduleIsStable = false;
  boolean theEagleHasLanded = false;

  LEM(String outlineName, String imageName) {
    super();
    moduleDestroy = false;
    outline = RG.loadShape(outlineName);
    lemImage=loadImage(imageName);
    mainEngine = minim.loadFile("mainEngine.wav");
    reactionControl = minim.loadFile("reactionControl.mp3");
    eagleHasLanded = minim.loadFile("eagleHasLanded.wav");

    mainEngine.setGain(-100);
    mainEngine.loop();

    reactionControl.setGain(-100);
    reactionControl.loop();



    if (outline == null) {
      println("ERROR: Couldn't find the shapes called 'object' and 'outline' in the SVG file.");
      return;
    }

    // Make the shapes fit in a rectangle of size (w, h)
    // that is centered in 0
    outline.transform(-w/2, -h/2, w, h); 

    RPoint[] points = outline.getPoints();

    if (points==null) return;

    for (int i=0; i<points.length; i++) {
      this.vertex(points[i].x, points[i].y);
    }

    this.setNoFill();
    this.setNoStroke();
  }

  void draw(PGraphics applet) {
    // preDraw(applet);
    // outline.draw(applet);
    // postDraw(applet);

    this.checkState();
    this.engine();


    if (keyPressed)
    {

      if (key == CODED)
      {
        if ( keyCode == UP) 
        {
          this.trottleMorePower();
        }
        if ( keyCode == DOWN) 
        {
          this.trottleLessPower();
        }

        if ( keyCode == LEFT) 
        {
          this.turnLeft();
        }
        if ( keyCode == RIGHT) 
        {
          this.turnRight();
        }
      }
    }


    pushMatrix();
    noStroke();
    ellipseMode(CENTER);
    translate(this.getX(), this.getY());
    rotate(this.getRotation());
    if (trottle>0)
    {
      fill(200, 20, 20, 100);
      ellipse(0, h/2-3, 10, trottle*3-(random(0, 15)));
      fill(200, 20, 20, 150);
      ellipse(0, h/2-3, 7, trottle*2-(random(0, 10)));
      fill(200, 20, 20, 255);
      ellipse(0, h/2-3, 5, trottle-(random(0, 5)));
    }
    popMatrix();

    if (jetLeftDisplay) {
      pushMatrix();
      noStroke();
      fill(200, 20, 20, random(100, 255));
      ellipseMode(CENTER);
      translate(lunarModule.getX(), lunarModule.getY());
      rotate(lunarModule.getRotation());
      ellipse(w/2, -12, 20+random(0, 20), 3);
      popMatrix();
      jetLeftDisplay=false;
      reactionControl.setGain(0);
    }

    if (jetRightDisplay)
    {
      pushMatrix();
      noStroke();
      fill(200, 20, 20, random(100, 255));
      ellipseMode(CENTER);
      translate(lunarModule.getX(), lunarModule.getY());
      rotate(lunarModule.getRotation());
      ellipse(-w/2, -12, 20+random(0, 20), 3);
      popMatrix();
      jetRightDisplay=false;
      reactionControl.setGain(0);
    }

    reactionControl.setGain((reactionControl.getGain())-1);


    pushMatrix();

    translate(this.getX(), this.getY());
    rotate(this.getRotation());
    //shape(rocket, -40, -60, 80, 80);            // Draw at coordinate (280, 40) at the default size
    image(lemImage, -w/2, -h/2, w, h);
    popMatrix();
  }

  void turnLeft(int jetPower)
  {
    jetLeftDisplay=true;
    this.addTorque(-jetPower);
  }

  void turnRight(int jetPower)
  {
    jetRightDisplay=true;
    this.addTorque(jetPower);
  }

  void turnLeft()
  {
    jetLeftDisplay=true;
    this.addTorque(-jetPowerDefault);
  }

  void turnRight()
  {
    jetRightDisplay=true;
    this.addTorque(jetPowerDefault);
  }


  void trottleMorePower()
  {
    if (this.fuel > 0) trottle += 1;
  }

  void trottleLessPower()
  {
    if (this.fuel > 0) trottle -= 1;
  }

  void engine()
  {
    if (this.fuel>0)
    {
      if (trottle <= 0)
      {
        trottle=0;
        mainEngine.setGain(-100);
      }

      if (trottle >= 30)
      {
        trottle=30;
      }

      float impulseX = (trottle * sin(lunarModule.getRotation()))*0.1 ;
      float impulseY = (trottle * cos(lunarModule.getRotation()))*0.1 ;

      this.fuel -= trottle/100;

      if (trottle >0)
      {
        this.addImpulse(impulseX, -impulseY);
        mainEngine.setGain(map(trottle, 0, 30, -25, 0));
      }
    }
    else if (this.fuel <= 0)
    {
      if (trottle > 0.5)
      {
        trottle -= trottle*0.1;
        mainEngine.setGain(map(trottle, 0, 30, -25, 0));
      }
      if (trottle < 0.5)
      {
        trottle = 0;
        mainEngine.setGain(map(trottle, 0, 30, -25, 0));
      }
    }
  }


  void checkState()
  {


    if ( this.getVelocityY() == 0 && this.getVelocityX() == 0 && this.getAngularVelocity() == 0 && trottle == 0)
    {
      moduleIsStable = true;
    }
    else { 
      moduleIsStable = false;
    }

    if (this.getY() < -height/2)
    {
      this.destroy();
    }

    if ( this.getContacts().size() > 0)
    {
      if (abs(this.getVelocityY()) < criticalSpeed 
        && abs(lunarModule.getVelocityX()) < criticalSpeed 
        && abs(lunarModule.getAngularVelocity()) < criticalSpeed)

      {
        safeContact = true;
        //println("the eagle has landed!");
      }
      else
      {
        this.destroy();
      }
    }
    if (safeContact && moduleIsStable)
    {
      //  textSize(10);
      textFont(font, 16);
      
      if (this.getX() <= width/2) text("The Eagle has landed!", this.getX()+35, this.getY()-30);
      else if (this.getX() >= width/2) text("The Eagle has landed!", this.getX()-135, this.getY()-30);

      if (!theEagleHasLanded)
      {
        eagleHasLanded.play(0);
      }
      theEagleHasLanded = true;
    }
    else theEagleHasLanded = false;
  }




  void destroy()
  {
    //createSCRAP(this.getX(), this.getY(), this.getVelocityX(), this.getVelocityY(), this.getRotation(), "lem_broken.svg", "lem_broken.png");
    mainEngine.pause();
    reactionControl.pause();

    moduleDestroy = true;

    if (this.getContacts().size() > 0)
    {
      ArrayList contacts = this.getContacts();
      FContact cotactPoint = (FContact)contacts.get(0);

      exp = new explosion(cotactPoint.getX(), cotactPoint.getY());
    }
    else
    {
      exp = new explosion(this.getX(), this.getY());
    }
    println("destroy");
    world.remove(this);
  }
}


void createLEM(float x, float y, String outlineName, String imageName, float fuel) {

  lunarModule = new LEM(outlineName, imageName);
  lunarModule.setPosition(x, y);
  lunarModule.setDamping(0.3);
  lunarModule.setRestitution(0.5);
  lunarModule.setVelocity(0, 70);
  lunarModule.fuel=fuel;

  world.add(lunarModule);
  fuelIndicator.setRange(0, lunarModule.fuel);
}

