// Mods.cpp
#include "Mods.h"
#include <GL/glew.h>
#include <glm/gtc/matrix_transform.hpp>

void Mods::drawOreESP(const World& w, const glm::mat4& viewProj) const {
if (!espOreEnabled) return;
// Упрощённо: рисуем точки поверх руды (в реальном проекте — батчинг линий)
for (int x = 0; x < World::SIZE; ++x)
for (int y = 0; y < World::HEIGHT; ++y)
for (int z = 0; z < World::SIZE; ++z) {
if (!w.isOre(x, y, z)) continue;
glm::vec4 clip = viewProj * glm::vec4(x + 0.5f, y + 0.5f, z + 0.5f, 1.f);
if (clip.w <= 0.f) continue;
glm::vec3 ndc = glm::vec3(clip) / clip.w;
(void)ndc;
}
}

void Mods::shoot(const glm::vec3& origin, const glm::vec3& dir, const World& w) const {
if (!gunEnabled) return;
// Raycast по блокам: шаг 0.1 до 64 блоков
for (float t = 0.f; t < 64.f; t += 0.1f) {
glm::vec3 p = origin + dir * t;
int bx = (int)floor(p.x), by = (int)floor(p.y), bz = (int)floor(p.z);
if (w.get(bx, by, bz) != BlockType::Air) {
// Попадание: здесь можно добавить частицы/урон
break;
}
}
}