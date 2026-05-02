module state;

import app;
import parin;
import titlestate;
import levelone;
import leveltwo;
import levelthree;
import gameover;
import tutorial;

alias State = Union!(StateBase, TitleState, Level1State, Level2State, Level3State, GameOverState, TutorialState);

struct StateBase
{
    void ready()
    {
    }

    bool update(float dt)
    {
        return false;
    }

    void finish()
    {
    }
}

struct StateManager
{
    alias Base = State.Base;

    Rgba color;
    State _current;
    State _next;

    List!Vec2 stars;
    bool isSecret = false;

    bool transitioning;
    float transitionDuration = 1.5f;
    float transitionTime = 0.0f;

    void ready()
    {
        _current.call!"ready"();
    }

    bool update(float dt)
    {
        if (Keyboard.m.isPressed())
        {
            if (masterVolume == 0.0f)
            {
                setMasterVolume(1.0f);
            }
            else
            {
                setMasterVolume(0.0f);
            }
        }

        if (transitioning)
        {
            this.transitionTime += dt;

            if (transitionTime >= transitionDuration * 0.5 && !_next.isType!Base)
            {
                finish();
                _current = _next;
                ready();
                _next = Base();
            }

            if (transitionTime >= transitionDuration)
            {
                transitioning = false;
                transitionTime = 0.0f;
            }
            drawTransition();
            return false;
        }

        auto result = _current.call!"update"(dt);

        if (!_next.isType!Base)
        {
            transitioning = true;
            transitionTime = 0;
        }

        return result;
    }

    void finish()
    {
        _current.call!"finish"();
    }

    void changeTo(S)()
    {
        if (_current.isType!Base)
        {
            _current = S();
            ready();
        }
        else
        {
            _next = S();
        }
    }

    void drawTransition()
    {
        float half = transitionDuration * 0.5;
        ubyte alpha;

        if (transitionTime < half)
        {
            alpha = cast(ubyte)((transitionTime / half) * 255);
        }
        else
        {
            alpha = cast(ubyte)(((transitionDuration - transitionTime) / half) * 255);
        }
        drawRect(Rect(resolution), Rgba(0, 0, 0, alpha));
    }

    void drawStars()
    {
        foreach (s; manager.stars)
        {
            drawCirc(Circ(s, 1), FOREGROUND_COLOR);
        }
    }

}
