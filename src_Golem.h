// Golem.h
#pragma once
#include <glm/glm.hpp>

class Golem {
public:
glm::vec3 position{40.f, 20.f, 40.f};
float health = 100.f;
glm::vec3 color{0.2f, 0.7f, 0.2f}; // зелёный мох
void update(float dt, const glm::vec3& playerPos);
};