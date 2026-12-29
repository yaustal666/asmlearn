#include <iostream>

extern "C" int IntegerAddSub_(int a, int b, int c, int d);

int main() {
    int a, b, c, d, result;
    a = 10;
    b = 20;
    c = 30;
    d = 18;

    result = IntegerAddSub_(a, b, c, d);
    std::cout << result << "\n";
}