// World.cpp
#include "World.h"
#include <random>

World::World() : blocks(SIZE * SIZE * HEIGHT, BlockType::Air) {}

BlockType World::get(int x, int y, int z) const {
if (x < 0 || x >= SIZE || y < 0 || y >= HEIGHT || z < 0 || z >= SIZE) return BlockType::Air;
return blocks[idx(x, y, z)];
}
void World::set(int x, int y, int z, BlockType t) {
if (x < 0 || x >= SIZE || y < 0 || y >= HEIGHT || z < 0 || z >= SIZE) return;
blocks[idx(x, y, z)] = t;
}
bool World::isOre(int x, int y, int z) const {
BlockType t = get(x, y, z);
return t == BlockType::IronOre || t == BlockType::GoldOre;
}
void World::generate() {
std::mt19937 rng(1337);
std::uniform_int_distribution<int> ore(0, 100);
for (int x = 0; x < SIZE; ++x)
for (int z = 0; z < SIZE; ++z) {
int h = 8 + (x * 7 + z * 13) % 5; // простой рельеф
for (int y = 0; y < h; ++y) {
BlockType t = BlockType::Stone;
if (y == h - 1) t = BlockType::Grass;
else if (y > h - 4) t = BlockType::Dirt;
if (y < h - 2 && ore(rng) < 8) t = BlockType::IronOre;
if (y < h - 3 && ore(rng) < 3) t = BlockType::GoldOre;
set(x, y, z, t);
}
}
}