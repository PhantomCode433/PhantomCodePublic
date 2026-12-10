#include <GL/glew.h>
#include <GLFW/glfw3.h>
#include <glm/glm.hpp>
#include <glm/gtc/matrix_transform.hpp>
#include <glm/gtc/type_ptr.hpp>
#include "Shader.h"
#include "World.h"
#include "Player.h"
#include "Mods.h"
#include "Golem.h"
#include "Menu.h"

int main() {
if (!glfwInit()) return -1;
glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);
GLFWwindow* win = glfwCreateWindow(1280, 720, "Minecraft, edited by Vlamkid", nullptr, nullptr);
if (!win) { glfwTerminate(); return -1; }
glfwMakeContextCurrent(win);
glewInit();
glEnable(GL_DEPTH_TEST);

Shader shader("assets/shaders/vertex.glsl", "assets/shaders/fragment.glsl");
World world; world.generate();
Player player;
Mods mods;
Golem golem;
Menu menu;

glfwSetInputMode(win, GLFW_CURSOR, GLFW_CURSOR_DISABLED);
double lastX = 640, lastY = 360;
glfwSetCursorPosCallback(win, [](GLFWwindow* w, double x, double y) {
static double lx = 640, ly = 360;
float dx = (float)(x - lx), dy = (float)(y - ly);
lx = x; ly = y;
auto* p = (Player*)glfwGetWindowUserPointer(w);
if (p) p->processMouse(dx, dy);
});
glfwSetWindowUserPointer(win, &player);

float last = (float)glfwGetTime();
while (!glfwWindowShouldClose(win)) {
float now = (float)glfwGetTime();
float dt = now - last; last = now;

if (glfwGetKey(win, GLFW_KEY_ESCAPE) == GLFW_PRESS)
glfwSetWindowShouldClose(win, true);
if (glfwGetKey(win, GLFW_KEY_W) == GLFW_PRESS) player.position += player.getFront() * 5.f * dt;
if (glfwGetKey(win, GLFW_KEY_S) == GLFW_PRESS) player.position -= player.getFront() * 5.f * dt;
if (glfwGetKey(win, GLFW_KEY_SPACE) == GLFW_PRESS) mods.shoot(player.position, player.getFront(), world);

golem.update(dt, player.position);

glClearColor(0.5f, 0.7f, 1.f, 1.f);
glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

glm::mat4 view = glm::lookAt(player.position, player.position + player.getFront(), glm::vec3(0,1,0));
glm::mat4 proj = glm::perspective(glm::radians(70.f), 1280.f/720.f, 0.1f, 200.f);
glm::mat4 vp = proj * view;
mods.drawOreESP(world, vp);

menu.render(mods);
glfwSwapBuffers(win);
glfwPollEvents();
}
glfwTerminate();
return 0;
}