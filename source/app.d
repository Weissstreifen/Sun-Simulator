import parin;
import state;
import titlestate;
import gameover;

StateManager manager;

enum Rgba BACKGROUND_COLOR = Rgba(37, 12, 2);
enum Rgba FOREGROUND_COLOR = Rgba(255, 255, 161);
enum Rgba FOREGROUND_COLOR_ALPHA = Rgba(255, 255, 161, 180);
enum int NUMBER_OF_BACKGROUND_STARS = 69;

void ready()
{
    lockResolution(960, 540);
    setWindowBackgroundColor(BACKGROUND_COLOR);
    setDefaultTexture(loadTexture("spritesheet.png"));

    import std.random : uniform;

    foreach (i; 0 .. NUMBER_OF_BACKGROUND_STARS)
    {
        manager.stars ~= Vec2(uniform!"[]"(32, 928), uniform!"[]"(100, 440));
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

mixin runGame!(ready, update, finish);
