void begin()
{
  image(moonSky, 0, 0, width, height);
  shape(beginShape, 0, 0);            // Draw at coordinate (280, 40) at the default size

  pushMatrix();
  fill(255);
  beginBar=beginBar*1.05;

  noStroke();
  rect(0, height-10, beginBar, 10);
  popMatrix();


  if (beginBar>width+200) 

  {    

    image(moonSky, 0, 0, width, height);
    telemetry();

    createLEM(width/2, -100, "outline.svg", "lem.png", 1000);
    beginned = true;
  }
}

int beginnedMoment = 0;

