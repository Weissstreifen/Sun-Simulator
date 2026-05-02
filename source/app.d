import parin;
import state;
import titlestate;
import gameover;

StateManager manager;

enum Rgba BACKGROUND_COLOR = Rgba(37, 12, 2);
enum Rgba FOREGROUND_COLOR = Rgba(255, 255, 161);
enum Rgba FOREGROUND_COLOR_ALPHA = Rgba(255, 255, 161, 180);
enum int NUMBER_OF_BACKGROUND_STARS = 69;

SoundId backgroundMusic = SoundId();
SoundId laserSound = SoundId();

void ready()
{
    lockResolution(960, 540);
    setWindowBackgroundColor(BACKGROUND_COLOR);
    setDefaultTexture(loadTexture("spritesheet.png"));

    laserSound = loadSound("laser.ogg", 0.2, 1.0, true);
    backgroundMusic = loadSound("background.mp3", 0.02, 1.0, true);
    backgroundMusic.playSound();
    setMasterVolume(1.0f);

    foreach (i; 0 .. NUMBER_OF_BACKGROUND_STARS)
    {
        int x = randi() % (928 - 32) + 32;
        int y = randi() % (440 - 100) + 100;
        manager.stars.push(Vec2(x, y));
    }

    manager.changeTo!TitleState();
}

bool update(float dt)
{
    if (Keyboard.f11.isPressed)
    {
        toggleIsFullscreen();
    }

    if (Keyboard.space.isPressed())
    {
        manager.changeTo!TitleState();
    }

    return manager.update(dt);
}

void finish()
{
    manager.finish();
}

mixin runGame!(ready, update, finish, defaultEngineWidth, defaultEngineHeight, "Sun Simulator");
