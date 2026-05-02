module ui;

import app;
import parin;
import planet;

void drawUI(List!Planet planets)
{
    drawRect(Rect(Vec2(0), Vec2(resolution.x, 64)), BACKGROUND_COLOR);
    drawRect(Rect(Vec2(0), Vec2(resolution.x, 64)), FOREGROUND_COLOR, 2);
    drawRect(Rect(Vec2(0, resolution.y - 64), Vec2(resolution.x, 64)), BACKGROUND_COLOR);
    drawRect(Rect(Vec2(0, resolution.y - 64), Vec2(resolution.x, 64)), FOREGROUND_COLOR, 2);
    foreach (i, p; planets)
    {
        drawPlanetUI(Vec2(32 + i * 160, 32), p);
        drawPlanetTargetUI(Vec2(32 + i * 160, resolution.y - 32), p);
    }
}

void drawPlanetUI(Vec2 pos, Planet p)
{
    Sprite s = p.sprite;
    DrawOptions drawOptions = DrawOptions(Hook.center);
    drawOptions.scale = Vec2(2);
    drawOptions.color = FOREGROUND_COLOR;
    s.position = pos;
    drawSprite(s);
    Vec2 textPos = pos;
    textPos.x += 64;
    drawText("{}C".fmt(p.temperature), textPos, drawOptions);
}

void drawPlanetTargetUI(Vec2 pos, Planet p)
{
    Sprite s = p.sprite;
    DrawOptions drawOptions = DrawOptions(Hook.center);
    drawOptions.scale = Vec2(2);
    drawOptions.color = FOREGROUND_COLOR;
    s.position = pos;
    drawSprite(s);
    Vec2 textPos = pos;
    textPos.x += 64;

    if (p.isEarth && p.cooked)
    {
        drawText("COOKED!", textPos, drawOptions);
        return;
    }

    if (p.isHealthy())
    {
        drawText("OK!", textPos, drawOptions);
    }
    else
    {
        drawText("{}C".fmt(p.target), textPos, drawOptions);
    }
}
