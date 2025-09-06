String mainTrottle = "";
float myMainTrottle = 0;

void serialEvent(Serial myPort)
{
  String recived = "";
  while (myPort.available () > 0)
  {
    recived += myPort.readStringUntil('\n');
  }

  String [] data = recived.split(",");

  if (beginned)
  {
    lunarModule.trottle = map(int(data[1]), 0, 1023, 0, 30);
    
 //   delay(10);
     println(lunarModule.fuel);
 // myPort.write(lunarModule.fuel + "\n");
  }
  if (int(data[0]) == 1) lunarModule.turnLeft();
  else if (int(data[0]) == 2) lunarModule.turnRight();



}

String portname = null;

void openSerialPort()
{
  println("opening serial port");

  if (portname == null) {
    println("the lobster is not connected :-(");  // e.printStackTrace();


  } else if (portname != null) { 

  

    try
    {
      myPort = new Serial(this, portname, 9600);
      myPort.bufferUntil('\n');
      println("the lobster is connected :-)");  // e.printStackTrace();


    }

    catch (Exception e) {
      println("ERROR: " + e);


    }
  }
}


void selectSerialPort()
{
  String result = (String) JOptionPane.showInputDialog(this, 
  "Select the serial port that corresponds to your Primo board.", 
  "Select serial port", 
  JOptionPane.PLAIN_MESSAGE, 
  null, 
  Serial.list(), 
  0);

  if (result != null) {
    portname = result;
    println("selected serial port " + portname);
    openSerialPort();
  }
}


