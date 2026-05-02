module planet;

import parin;
import app;

struct Planet
{
    Vec2 position = Vec2(0);
    Vec2 sunPos = Vec2(0);
    bool active = false;
    float angle = 0.0f;
    float radX = 400.0f;
    float radY = 150.0f;
    float speed = 0.50f;
    float temperature = 0.0f;
    DrawOptions options = DrawOptions();
    Sprite sprite;
    float decay = 0.0;
    float heat = 0.0;
    bool cooked = false;
    float target = 0.0;
    bool isEarth = false;

    this(float angle, float radX, float radY, float speed, bool active, int index, float target)
    {
        this.active = active;
        this.angle = angle;
        this.temperature = -273.15;
        this.radX = radX;
        this.radY = radY;
        this.speed = speed;
        this.decay = 0.1;
        this.target = target;

        switch (index)
        {
        case 0:
            this.sprite = Sprite(32, 32, 0, 0, Hook.center);
            this.isEarth = true;
            break;
        case 1:
            this.sprite = Sprite(32, 32, 32, 0, Hook.center);
            break;
        case 2:
            this.sprite = Sprite(32, 32, 64, 0, Hook.center);
            break;
        case 3:
            this.sprite = Sprite(32, 32, 96, 0, Hook.center);
            break;
        case 4:
            this.sprite = Sprite(32, 32, 128, 0, Hook.center);
            break;
        case 5:
            this.sprite = Sprite(32, 32, 160, 0, Hook.center);
            break;
        default:
            this.sprite = Sprite(32, 32, 32, 32, Hook.center);
        }

    }

    void heatUp(float sunHeat)
    {
        this.heat = sunHeat;
    }

    bool isHealthy()
    {
        float epsilon = 50.0f;

        return this.cooked || abs(this.temperature - this.target) <= epsilon;
    }

    void update(float dt)
    {
        this.angle += dt * this.speed;
        this.temperature = max(this.temperature - this.decay, -273.15);
        this.temperature += this.heat;

        if (this.isEarth && this.temperature > 500)
        {
            this.cooked = true;
            manager.isSecret = true;
        }

        this.heat = max(this.heat - 2, 0);

        float x = cos(this.angle) * this.radX;
        float y = sin(this.angle) * this.radY;

        this.position = this.sunPos + Vec2(x, y);
        this.sprite.position = this.position;

        drawSprite(this.sprite, options);

        if (!this.active)
        {
            return;
        }
    }

}
