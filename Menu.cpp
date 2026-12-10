// Menu.cpp
#include "Menu.h"
#include <GLFW/glfw3.h>
#include <iostream>

void Menu::render(Mods& mods) {
if (!visible) return;
// Упрощённое меню без ImGui (кнопки через консоль/клавиши)
std::cout << "=== Minecraft, edited by Vlamkid ===\n"
<< "1. Settings\n2. Start Playing\n3. Change Graphics\n4. Mods\n";
// В реальном проекте: ImGui::Button(...)
mods.espOreEnabled = true; // пример: включён ESP
mods.gunEnabled = true; // пример: включён мод оружия
}