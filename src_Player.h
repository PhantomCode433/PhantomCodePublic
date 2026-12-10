// Player.h
#pragma once
#include <glm/glm.hpp>

class Player {
public:
glm::vec3 position{32.f, 20.f, 32.f};
glm::vec3 front{0.f, 0.f, -1.f};
float yaw = -90.f, pitch = 0.f;
bool hasGun = false;
void processMouse(float dx, float dy);
glm::vec3 getFront() const;
};