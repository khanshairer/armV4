#include <stdio.h>
#include <stdlib.h>

extern int factorial(int n);   // your ARM function

int c_factorial(int n) {
    if (n <= 1) return 1;
    return n * c_factorial(n - 1);
}

int test_harness(void)
{
    for (int n = 1; n <= 10; n++) {
        int res = factorial(n);
        int expected = c_factorial(n);

        if (res != expected) {
            printf("FAIL n=%d expected=%d got=%d\n", n, expected, res);
            return 1;
        }
        else {
            printf("PASS n=%d factorial=%d\n", n, res);
        }
    }

    return 0;
}

int main() {
    return test_harness();
}
