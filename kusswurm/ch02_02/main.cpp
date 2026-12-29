#include <iostream>

extern "C" unsigned int IntegerLogical_(unsigned int a, unsigned int b, unsigned int c, unsigned int d);

extern "C" unsigned int g_Val1 = 0;

int main() {
    unsigned int a, b, c, d, res;
    a = 0x00223344;
    b = 0x00775544;
    c = 0x00555555;
    d = 0x00998877;
    g_Val1 = 7;
    res = IntegerLogical_(a, b, c, d);
    std::cout << res << "\n";
}