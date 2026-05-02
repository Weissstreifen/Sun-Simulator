module gameover;

import parin;
import app;
import state;
import titlestate;

import sun;
import planet;
import ui;

struct GameOverState
{
    mixin distinct!StateBase;
    Sun sun;
    Sprite yellowSign;
    Vec2 scalo = Vec2(1.0f);
    float sDir = 1.0f;

    void ready()
    {
        this.sun = Sun(Vec2(100), false);
        this.sun.position = resolution() / 2;
        this.yellowSign = Sprite(45, 54, 0, 96, Hook.center);
    }

    bool update(float dt)
    {
        if (Keyboard.space.isPressed)
        {
            manager.changeTo!TitleState();
        }
        if (manager.isSecret)
        {
            drawSecretEnding(dt);
        }
        else
        {
            drawNormalEnding(dt);
        }
        return Keyboard.esc.isPressed;
    }

    void drawNormalEnding(float dt)
    {
        this.sun.update(dt);
        DrawOptions options = DrawOptions();
        options.scale = Vec2(4);
        options.color = FOREGROUND_COLOR;
        options.hook = Hook.center;
        drawText("You are a good Sun!", Vec2(resolution.x / 2, 60), options);
        drawText("Thanks for playing! <3", Vec2(resolution.x / 2, 110), options);
        options.scale = Vec2(2);
        drawText("There is a secret ending if you cook in Level 1.", Vec2(resolution.x / 2, 370), options);
        drawText("A Game by Weissstreifen.", Vec2(resolution.x / 2, 420), options);
        drawText("Press <space> to go to the title.", Vec2(resolution.x / 2, 470), options);
    }

    void drawSecretEnding(float dt)
    {
        this.yellowSign.position = resolution / 2;
        DrawOptions options = DrawOptions();
        this.scalo += dt * this.sDir;

        if (this.scalo.x < 0.5)
        {
            this.sDir = 1.0f;
        }

        if (this.scalo.x > 3)
        {
            this.sDir = -1.0f;
        }

        options.scale = this.scalo;
        drawSprite(this.yellowSign, options);

        DrawOptions tOptions = DrawOptions();
        tOptions.scale = Vec2(4);
        tOptions.color = FOREGROUND_COLOR;
        tOptions.hook = Hook.center;
        drawText("Betelgeuse, my Star!", Vec2(resolution.x / 2, 60), tOptions);
        drawText("Thanks for playing! <3", Vec2(resolution.x / 2, 110), tOptions);

        tOptions.scale = Vec2(2);
        drawText("A Game by Weissstreifen.", Vec2(resolution.x / 2, 420), tOptions);
        drawText("Press <space> to go to the title.", Vec2(resolution.x / 2, 470), tOptions);

    }

    void finish()
    {
    }
}
