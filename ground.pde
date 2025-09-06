void createGround()
{
  randomSeed(rSeed);
  lunarGround = new FPoly();

  moonGroundShape.beginDraw();
  moonGroundShape.background(0);
  moonGroundShape.smooth();


  moonGroundShape.fill(255);
  moonGroundShape.noStroke();

  moonGroundShape.beginShape();

  lunarGround.vertex(width, height-50);
  lunarGround.vertex(width, height);
  lunarGround.vertex(0, height);
  lunarGround.vertex(0, height-50);

  moonGroundShape.vertex(width, height-50);
  moonGroundShape.vertex(width, height);
  moonGroundShape.vertex(0, height);
  moonGroundShape.vertex(0, height-50);


  for (int i=width/gResolution; i<width-(width/gResolution); i=i+(width/gResolution))
  {
    float rValue = random(10, gDifference);
    lunarGround.vertex(i, height-rValue);
    moonGroundShape.vertex(i, height-rValue);
  }

  moonGroundShape.endShape();
  moonGroundShape.endDraw();

  moonGround.mask(moonGroundShape);

  lunarGround.setStatic(true);
  lunarGround.setFillColor(color(210,0));
  lunarGround.setNoStroke();
  lunarGround.setRestitution(0.3);
  lunarGround.setDamping(0.3);
  lunarGround.setAngularDamping(0.3);
  lunarGround.setDensity(1);
  world.add(lunarGround);
}


void checkPosition()
{
  if ( lunarModule.getX() > width)
  {
    rSeed++;

    lunarModule.setPosition(lunarModule.getX() - width, lunarModule.getY());
    world.remove(lunarGround);
    createGround();
  }

  if ( lunarModule.getX() < 0)
  {
    rSeed--;

    lunarModule.setPosition(lunarModule.getX() + width, lunarModule.getY());
    world.remove(lunarGround);
    createGround();
  }
}

