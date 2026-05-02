module leveltwo;

import parin;
import app;
import state;
import titlestate;
import levelone;
import levelthree;

import sun;
import planet;
import ui;

struct Level2State
{
    mixin distinct!StateBase;

    Sun sun;
    List!Planet planets;
    bool won = false;

    void ready()
    {
        this.sun = Sun(Vec2(100), true);
        this.sun.position = resolution() / 2;
        this.planets.push(Planet(1, 210, 155, 0.77, false, 1, 200.0f));
        this.planets.push(Planet(2, 130, 111, 0.55, false, 2, 600.0f));
        this.planets.push(Planet(3, 310, 87, 0.31, false, 3, 300.0f));
    }

    void checkIsOver()
    {
        foreach (p; this.planets)
        {
            if (!p.isHealthy())
            {
                return;
            }
        }

        this.won = true;
    }

    bool update(float dt)
    {
        manager.drawStars();
        this.sun.update(dt);
        foreach (ref p; this.planets)
        {
            p.sunPos = this.sun.position;
            p.update(dt);

            if (this.sun.hits(p))
            {
                p.heatUp(this.sun.power);
            }

        }
        drawUI(this.planets);

        checkIsOver();
        if (this.won)
        {
            this.sun.active = false;
            DrawOptions options = DrawOptions();
            options.scale = Vec2(4);
            options.color = FOREGROUND_COLOR;
            options.hook = Hook.center;
            drawText("You did it!", Vec2(resolution.x / 2, 120), options);
            options.scale = Vec2(2);
            drawText("Press <space> to continue.", Vec2(resolution.x / 2, 160), options);
            if (Keyboard.space.isPressed)
            {
                manager.changeTo!Level3State();
            }
        }

        return Keyboard.esc.isPressed;
    }

    void finish()
    {
    }
}
