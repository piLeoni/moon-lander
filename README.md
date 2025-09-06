# Moon Lander (2014)

This is a classic lunar lander game simulation I created back in 2014 using the [Processing](https://processing.org/) framework.

The goal of the game is to safely land the Lunar Excursion Module (LEM) on the moon's surface. The game features:
- A simple physics engine
- Telemetry display for altitude and velocity
- Sound effects for the main engine, thrusters, explosions, and successful landings
- Visual assets for the lander, moonscape, and explosions

## Project Structure

The project is organized into several `.pde` files, each handling a different aspect of the game:

- `moon_lander_console.pde`: The main sketch that initializes and runs the game loop.
- `LEM.pde`: Contains the logic for the lander, including its movement, physics, and drawing.
- `ground.pde`: Manages the generation and drawing of the lunar surface.
- `explosion.pde`: Handles the explosion animation and sound when the lander crashes.
- `telemetry.pde`: Renders the flight data on the screen.
- `serial.pde`: Was likely used for communicating with external hardware, such as a custom controller.
- `data/`: A directory containing all the images and sound files used in the game.

## How to Run

To run this project, you will need the [Processing IDE](https://processing.org/download). 
1. Download and install the IDE.
2. Open the `moon_lander_console.pde` file.
3. Click the "Run" button.
