#include <iostream>
#include "calculator.h"
int main() {
    int a = 10, b = 4;
    std::cout << "add=" << calc::add(a,b) << "\n";
    std::cout << "sub=" << calc::sub(a,b) << "\n";
    return 0;
}


