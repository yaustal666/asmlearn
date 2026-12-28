#include <stdio.h>

int main() {
    int n;
    scanf("%d", &n);
    unsigned int s = 0;

    for(int i = 0; i < n; i++) {
        if (i % 2 == 0) {
            s += 1;
        } else {
            s += 2;
        }
    }
}