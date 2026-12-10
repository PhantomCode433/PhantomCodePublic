// Player.cpp
#include "Player.h"
#include <glm/gtc/matrix_transform.hpp>

void Player::processMouse(float dx, float dy) {
yaw += dx * 0.1f;
pitch -= dy * 0.1f;
if (pitch > 89.f) pitch = 89.f;
if (pitch < -89.f) pitch = -89.f;
glm::vec3 f;
f.x = cos(glm::radians(yaw)) * cos(glm::radians(pitch));
f.y = sin(glm::radians(pitch));
f.z = sin(glm::radians(yaw)) * cos(glm::radians(pitch));
front = glm::normalize(f);
}
glm::vec3 Player::getFront() const { return front; }