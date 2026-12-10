// Golem.cpp
#include "Golem.h"
#include <glm/gtc/constants.hpp>

void Golem::update(float dt, const glm::vec3& playerPos) {
glm::vec3 toPlayer = playerPos - position;
float dist = glm::length(toPlayer);
if (dist > 3.f && dist < 20.f) {
position += glm::normalize(toPlayer) * 2.f * dt;
}
}