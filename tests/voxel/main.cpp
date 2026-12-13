// Headless: raylib is only used for its math types, no window
#include <FastNoise/FastNoise.h>
#include <nbt_tags.h>
#include <raylib-cpp.hpp>

#include <iostream>

int main()
{
    auto noise = FastNoise::New<FastNoise::Simplex>();
    const float height = noise->GenSingle2D(1.0f, 2.0f, 1337);

    const raylib::Vector3 block(1.0f, height, 2.0f);

    nbt::tag_compound chunk{{"y", block.y}};

    std::cout << "Voxel devshell OK: height " << static_cast<float>(chunk.at("y").as<nbt::tag_float>()) << '\n';
    return 0;
}
