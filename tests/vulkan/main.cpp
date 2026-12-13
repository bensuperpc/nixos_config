// Headless: only the loader is used, no GPU or window needed
#include <SDL3/SDL.h>
#include <vulkan/vulkan.h>
#include <GLFW/glfw3.h>
#include <glm/glm.hpp>

#include <cstdio>

int main()
{
    uint32_t version = 0;
    if (vkEnumerateInstanceVersion(&version) != VK_SUCCESS)
        return 1;

    std::printf("Vulkan devshell OK: loader %u.%u, %s, SDL %d, dot = %.0f\n",
        VK_API_VERSION_MAJOR(version), VK_API_VERSION_MINOR(version),
        glfwGetVersionString(), SDL_GetVersion(),
        glm::dot(glm::vec3(1, 2, 3), glm::vec3(1)));
    return 0;
}
