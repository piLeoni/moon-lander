/*
  MOON LANDER 0.1
 -------------------------- 
 by Pietro Leoni
 pietroleoni.com
 --------------------------
 pietro.leoni@gmail.com
 --------------------------
 
 Copyright (C) 2013  Pietro Leoni
 
 This program is free software: you can redistribute it and/or modify
 it under the terms of the GNU General Public License as published by
 the Free Software Foundation, either version 3 of the License, or
 (at your option) any later version.
 
 This program is distributed in the hope that it will be useful,
 but WITHOUT ANY WARRANTY; without even the implied warranty of
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 GNU General Public License for more details.
 
 You should have received a copy of the GNU General Public License
 along with this program.  If not, see <http://www.gnu.org/licenses/>.
 
 */
import java.awt.event.KeyEvent;
import javax.swing.JOptionPane;

import fisica.*;
import geomerative.*;
import controlP5.*;
import ddf.minim.*;
import processing.serial.*;     

ControlP5 cp5;

Minim minim;
AudioPlayer deepSpace;

Knob trottleIndicator;
Range verticalSpeedIndicator;
Range horizontalSpeedIndicator;
Range rotationSpeedIndicator;
Range rotationIndicator;
Slider fuelIndicator;


FWorld world;
LEM lunarModule;
FPoly lunarGround;

explosion exp;

int selectedPort = 3;

PShape beginShape;
PImage lem, lemB, lemLight, moonSky, moonGround;
PGraphics moonGroundShape;
PFont font;

boolean beginned = false;

float beginBar=1;

int gDifference = 200;
int gResolution = 10;
int rSeed = int(random(100));

Serial myPort;               



void setup() {
  size(900, 600, P3D );
  smooth(8);
  selectSerialPort();
  //  openSerialPort();

  beginShape = loadShape("begin.svg");
  moonSky = loadImage("moonSky.png");
  moonGround = loadImage("moonGround2.png");

  moonGroundShape = createGraphics(width, height);

  minim = new Minim(this);
  deepSpace =  minim.loadFile("spaceSounds.mp3");
  deepSpace.loop();


  font = createFont("titillium", 16);

  Fisica.init(this);

  world = new FWorld();
  world.setEdges();
  world.setGravity(0, 11);
  world.remove(world.left);
  world.remove(world.right);
  world.remove(world.top);
  world.remove(world.bottom);


  RG.init(this);
  RG.setPolygonizer(RG.ADAPTATIVE);

  createGround();

  println(Serial.list());
  println("selected port: ");
  println(selectedPort);
  try
  {
    println("try to connect to " + selectedPort);  // e.printStackTrace();

    myPort = new Serial(this, Serial.list()[selectedPort], 9600);
    myPort.bufferUntil('\n');
  } 
  catch (Exception e) {
    println("ERROR: " + e);
  }
}


void draw() {
  if (beginned)
  {  
    image(moonSky, 0, 0, width, height);

    checkPosition();
    telemetryUpdate();

    world.draw(this);
    world.step();


    if (lunarModule.moduleDestroy)
    {
      exp.display();
    }

    image(moonGround, 0, 0);
  } else {
   
    begin();
  }
}

