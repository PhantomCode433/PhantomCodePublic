#pragma once
#include <GL/glew.h>
#include <string>
#include <fstream>
#include <sstream>
#include <iostream>

class Shader {
public:
unsigned int ID;
Shader(const char* vsPath, const char* fsPath) {
std::string vsCode = readFile(vsPath);
std::string fsCode = readFile(fsPath);
unsigned int vs = compile(GL_VERTEX_SHADER, vsCode);
unsigned int fs = compile(GL_FRAGMENT_SHADER, fsCode);
ID = glCreateProgram();
glAttachShader(ID, vs); glAttachShader(ID, fs);
glLinkProgram(ID);
glDeleteShader(vs); glDeleteShader(fs);
}
void use() const { glUseProgram(ID); }
private:
static std::string readFile(const char* p) {
std::ifstream f(p);
std::stringstream ss; ss << f.rdbuf(); return ss.str();
}
static unsigned int compile(GLenum type, const std::string& src) {
unsigned int s = glCreateShader(type);
const char* c = src.c_str();
glShaderSource(s, 1, &c, nullptr);
glCompileShader(s);
int ok; glGetShaderiv(s, GL_COMPILE_STATUS, &ok);
if (!ok) { char log[1024]; glGetShaderInfoLog(s, 1024, nullptr, log); std::cerr << log << "\n"; }
return s;
}
};