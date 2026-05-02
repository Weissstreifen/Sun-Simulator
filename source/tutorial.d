module tutorial;
import parin;
import app;
import state;
import titlestate;

struct TutorialState 
{
    mixin distinct!StateBase;

    void ready()
    {
    }

    bool update(float dt)
    {
        auto options = DrawOptions(FOREGROUND_COLOR, Hook.center);
        options.scale = Vec2(4);
        drawText("How to Play", resolution * Vec2(0.5, 0.1), options, TextOptions());

        if (Keyboard.space.isPressed())
        {
            manager.changeTo!TitleState();
        }

        options = DrawOptions();
        options.scale = Vec2(2);
        options.color = FOREGROUND_COLOR;
        options.hook = Hook.center;
        drawText("You are the sun, on the bottom of the screen you can see\nthe target temperatures of your planets. With the left\nand right mouse button you can control\nthe width of your solar warmth\nto heat up planets to their target\ntemperatures. The narrower the beam is, the more it heats\nup the planet.\nPlanets cool over time. So you have to\ntime your warmth to win!", Vec2(resolution.x / 2, 300), options);

        drawText("Press <space> to go to the title.", Vec2(resolution.x / 2, 500), options);

        return Keyboard.esc.isPressed;
    }

    void finish()
    {
    }

}    
