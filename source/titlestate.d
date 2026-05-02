module titlestate;
import parin;
import app;
import state;

import levelone;
import gameover;
import sun;
import planet;
import tutorial;

struct TitleState
{
    mixin distinct!StateBase;

    Sun sun;
    Planet earth;

    void ready()
    {
        this.sun = Sun(Vec2(100), false);
        this.earth = Planet(0, 140, 80, 0.5, false, 0, 0.0f);
    }

    bool update(float dt)
    {
        drawStars();
        auto options = DrawOptions(FOREGROUND_COLOR, Hook.center);
        options.scale = Vec2(4);
        drawText("~ Sun Simulator ~", resolution * Vec2(0.5, 0.1), options, TextOptions());

        this.sun.position = resolution() / 2;
        this.sun.update(dt);
        this.earth.sunPos = this.sun.position;
        this.earth.update(dt);

        if (Keyboard.space.isPressed())
        {
            manager.changeTo!Level1State();
        }

        if (Keyboard.q.isPressed())
        {
            manager.changeTo!TutorialState();
        }

        options = DrawOptions();
        options.scale = Vec2(2);
        options.color = FOREGROUND_COLOR;
        options.hook = Hook.center;
        drawText("by Weissstreifen", Vec2(resolution.x / 2 + 60, 85), options);
        drawText("Press <space> to start.", Vec2(resolution.x / 2, 470), options);
        drawText("Press <q> for a tutorial.", Vec2(resolution.x / 2, 500), options);
        return Keyboard.esc.isPressed;
    }

    void drawStars()
    {
        foreach (s; manager.stars)
        {
            drawCirc(Circ(s, 1), FOREGROUND_COLOR);
        }
    }

    void finish()
    {
    }
}
