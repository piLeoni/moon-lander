void telemetry() {

  int textW=100;
  int textH=15;
  cp5 = new ControlP5(this);

  PFont telemetryFont = createFont("Titillium", 10, true); 

  cp5.setControlFont(telemetryFont, 10);

  cp5.setColorBackground(color(255, 100));
  cp5.setColorForeground(color(255, 100));
  cp5.setColorLabel(color(255));
  cp5.setColorActive(color(1, 108, 158, 100));
  cp5.setColorValue(color(255));

  trottleIndicator= cp5.addKnob("trottleIndicator")
    .setLabel("trottle")
      .setRange(0, 30)
        .setValue(0)
          .setPosition(37, 20)
            .setRadius(35)
              .setDecimalPrecision(0)
                .setDragDirection(Knob.VERTICAL)
                  .setNumberOfTickMarks(5)
                    .lock()
                      ;

  verticalSpeedIndicator = cp5.addRange("verticalSpeed")
    .setLabel("v speed")
      .setPosition(20, 120)
        .setSize(100, 10)
          .setRange(-100, 100)
            .setRangeValues(0, 0)
              .setHandleSize(3)
                .lock()
                  ;

  horizontalSpeedIndicator = cp5.addRange("horizontalSpeed")
    .setLabel("h speed")
      .setPosition(20, 140)
        .setSize(100, 10)
          .setRange(-100, 100)
            .setRangeValues(0, 0)
              .setHandleSize(3)
                .lock()
                  ;

  rotationSpeedIndicator = cp5.addRange("rotationSpeedIndicator")
    .setLabel("r speed")
      .setPosition(20, 160)
        .setSize(100, 10)
          .setRange(-5, 5)
            .setRangeValues(0, 0)
              .setHandleSize(3) 
                .lock()
                  ;


  rotationIndicator = cp5.addRange("rotationIndicator")
    .setLabel("rotation")
      .setPosition(20, 180)
        .setSize(100, 10)
          .setRange(-180, 180)
            .setRangeValues(0, 0)
              .setHandleSize(3) 
                .lock()
                  ;

  fuelIndicator = cp5.addSlider("fuelIndicator")
    .setLabel("fuel")
      .setPosition(20, 200)
        .setSize(100, 20)
          .setRange(0, 1000)
            .lock()
              ;
}


void telemetryUpdate()
{

  float speedY = constrain(-lunarModule.getVelocityY(), -100, 100);
  float speedX = constrain(lunarModule.getVelocityX(), -100, 100);
  float rotationSpeed = lunarModule.getAngularVelocity();
  float rotation = degrees(lunarModule.getRotation())%360;


  trottleIndicator.setValue(lunarModule.trottle);

  verticalSpeedIndicator.setRangeValues(speedY, speedY);
  if (speedY < 0) verticalSpeedIndicator.setLowValueLabel("");
  if (speedY > 0) verticalSpeedIndicator.setHighValueLabel("");
  if (speedY == 0) {
    verticalSpeedIndicator.setLowValueLabel("");
    verticalSpeedIndicator.setHighValueLabel("");
  }

  horizontalSpeedIndicator.setRangeValues(speedX, speedX);
  if (speedX < 0) horizontalSpeedIndicator.setLowValueLabel("");
  if (speedX > 0) horizontalSpeedIndicator.setHighValueLabel("");
  if (speedX == 0) {
    horizontalSpeedIndicator.setLowValueLabel("");
    horizontalSpeedIndicator.setHighValueLabel("");
  }


  rotationSpeedIndicator.setRangeValues(constrain(rotationSpeed, -5, 5), constrain(rotationSpeed, -5, 5));
  if (rotationSpeed < 0) rotationSpeedIndicator.setLowValueLabel("");
  if (rotationSpeed > 0) rotationSpeedIndicator.setHighValueLabel("");
  if (rotationSpeed == 0) {
    rotationSpeedIndicator.setLowValueLabel("");
    rotationSpeedIndicator.setHighValueLabel("");
  }

  if (rotation <= -180) rotation += 360;
  if (rotation >= 180) rotation -= 360;

  if (rotation > 0)
  {
    rotationIndicator.setRangeValues(rotation, rotation);
    rotationIndicator.setLowValueLabel(int(rotation)+"°");

    rotationIndicator.setHighValueLabel("");
  }

  else if (rotation < 0)
  {
    rotationIndicator.setRangeValues(rotation, rotation);
    rotationIndicator.setLowValueLabel("");
    rotationIndicator.setHighValueLabel(int(rotation)+"°");
  }
  else if (rotation == 0)
  {
    rotationIndicator.setRangeValues(0, 0);
    rotationIndicator.setLowValueLabel("");
    rotationIndicator.setHighValueLabel("");
  }

  fuelIndicator.setValue(lunarModule.fuel);
  if (lunarModule.fuel < 1)
  {
    fuelIndicator.setValueLabel("           out of fuel");
  }

  pushMatrix();
  fill(color(255));

  popMatrix();
}

