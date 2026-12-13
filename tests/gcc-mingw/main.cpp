#include <windows.h>

#include <iostream>
#include <thread>

int main()
{
    DWORD pid = 0;
    std::thread([&pid] { pid = GetCurrentProcessId(); }).join();

    std::cout << "MinGW devshell OK: pid " << pid << '\n';
    return pid == 0;
}
