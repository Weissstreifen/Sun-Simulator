module sun;

import parin;
import app;
import planet;

struct Sun
{
    TextureId atlas = TextureId();
    Sprite sprite = Sprite(64, 64, 0, 0, Hook.center);
    SpriteAnimation animation = SpriteAnimation(0, 5, 4, true);
    bool active = false;
    Vec2 position = Vec2(0);
    float wobble = 0.0f;
    float ampX = 6.0f;
    float ampY = 4.0f;
    float spdX = 2.0f;
    float spdY = 1.5f;
    int laserSegments = 100;
    int maxIntensity = 1000;
    int intensity = 0;
    float power;
    float basePower = 15;
    float fadeDuration = 0.3f;
    float fadeSpeed = 0.0f;
    bool fadingOut = false;

    this(Vec2 position, bool active = false)
    {
        this.position = position;
        this.sprite.position = this.position;
        this.atlas = loadTexture("sun_sheet.png");
        this.active = active;
    }

    void fadeOutSound()
    {
    }

    void drawLaser(float dt)
    {
        if (this.fadingOut && this.intensity > 0)
        {
            this.fadingOut = false;
        }

        if (this.fadingOut)
        {
            laserSound.setVolume(laserSound.volume - this.fadeSpeed * dt);
            if (laserSound.volume <= 0)
            {
                laserSound.setVolume(0.0f);
                this.fadingOut = false;
                laserSound.stopSound();
            }
            return;
        }

        if (this.intensity == 0)
        {
            this.fadingOut = true;
            this.fadeSpeed = laserSound.volume / this.fadeDuration;
            this.fadeOutSound();
            return;
        }

        laserSound.setVolume(0.2f);
        laserSound.playSound();

        Vec2 origin = this.position;
        Vec2 dir = (mouse() - origin).normalize();
        Vec2 right = Vec2(-dir.y, dir.x);

        float maxLength = 750.0f;

        Vec2 prevLeft;
        Vec2 prevRight;
        bool first = true;

        foreach (n; 0 .. laserSegments)
        {
            float t0 = n / cast(float) laserSegments;
            float t1 = (n + 1) / cast(float) laserSegments;

            float d0 = t0 * maxLength;
            float d1 = t1 * maxLength;

            Vec2 p0 = origin + dir * d0;
            Vec2 p1 = origin + dir * d1;

            float w0 = lerp(1.0f, this.intensity, t0);
            float w1 = lerp(1.0f, this.intensity, t1);

            Vec2 l0 = p0 - right * w0;
            Vec2 r0 = p0 + right * w0;
            Vec2 l1 = p1 - right * w1;
            Vec2 r1 = p1 + right * w1;

            if (!first)
            {
                drawLine(prevLeft, prevRight, FOREGROUND_COLOR, 1);
                drawLine(l1, r1, FOREGROUND_COLOR, 1);
                drawLine(prevLeft, l1, FOREGROUND_COLOR, 2);
                drawLine(prevRight, r1, FOREGROUND_COLOR, 2);
            }

            prevLeft = l1;
            prevRight = r1;
            first = false;
        }
    }

    void changeLaserWidth()
    {
        if (Mouse.left.isDown())
        {
            this.intensity = min(this.intensity + 10, this.maxIntensity);
        }

        if (Mouse.right.isDown())
        {
            this.intensity = max(this.intensity - 10, 0);
        }
    }

    float dot(Vec2 a, Vec2 b)
    {
        return a.x * b.x + a.y * b.y;
    }

    void debugDrawCone()
    {
        Vec2 origin = this.position;
        Vec2 dir = (mouse() - origin).normalize();

        float maxLength = 750.0f;

        // perpendicular vector
        Vec2 right = Vec2(-dir.y, dir.x);

        Vec2 tip = origin + dir * maxLength;

        // width at the end (same logic as hit test)
        float endWidth = this.intensity;

        Vec2 leftEdge = tip - right * endWidth;
        Vec2 rightEdge = tip + right * endWidth;

        // draw cone outline
        drawLine(Line(origin, leftEdge), Rgba(255));
        drawLine(Line(origin, rightEdge), Rgba(255));
        drawLine(Line(leftEdge, rightEdge), Rgba(255));
    }

    bool hits(Planet p)
    {
        if (this.intensity == 0)
        {
            return false;
        }
        Vec2 origin = this.position;
        Vec2 dir = (mouse() - origin).normalize;
        Vec2 v = p.position - origin;

        float maxLength = 750.0f;

        float proj = dot(v, dir);

        if (proj <= 0 || proj > maxLength)
        {
            return false;
        }

        Vec2 closest = origin + dir * proj;

        float dist = (p.position - closest).magnitude;

        float t = proj / maxLength;
        float width = lerp(1.0f, this.intensity, t);
        this.power = basePower / width;

        return dist <= width;
    }

    void update(float dt)
    {
        this.wobble += dt;
        float offX = sin(this.wobble * this.spdX) * this.ampX;
        float offY = cos(this.wobble * this.spdY) * this.ampY;

        this.sprite.position = this.position + Vec2(offX, offY);
        this.sprite.update(dt);
        this.sprite.play(this.animation);
        if (active)
        {
            this.changeLaserWidth();
            this.drawLaser(dt);
        }
        drawSprite(this.atlas, this.sprite, DrawOptions(Vec2(2)));
    }
}
