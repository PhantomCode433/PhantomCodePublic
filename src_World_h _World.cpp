// World.h
#pragma once
#include <vector>
#include <glm/glm.hpp>

enum class BlockType : uint8_t { Air = 0, Grass, Dirt, Stone, IronOre, GoldOre };

class World {
public:
static constexpr int SIZE = 64;
static constexpr int HEIGHT = 32;
World();
BlockType get(int x, int y, int z) const;
void set(int x, int y, int z, BlockType t);
bool isOre(int x, int y, int z) const;
void generate();
private:
std::vector<BlockType> blocks;
int idx(int x, int y, int z) const { return (y * SIZE + z) * SIZE + x; }
};