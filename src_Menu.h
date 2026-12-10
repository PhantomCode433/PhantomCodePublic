// Menu.h
#pragma once
#include "Mods.h"

class Menu {
public:
bool visible = true;
int selected = 0;
void render(Mods& mods);
bool startGame() const { return !visible; }
};