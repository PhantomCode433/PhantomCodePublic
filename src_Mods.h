// Mods.h
#pragma once
#include "World.h"
#include <glm/glm.hpp>

class Mods {
public:
bool espOreEnabled = false;
bool gunEnabled = false;
void drawOreESP(const World& w, const glm::mat4& viewProj) const;
void shoot(const glm::vec3& origin, const glm::vec3& dir, const World& w) const;
};