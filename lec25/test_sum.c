#include <stdio.h>

extern int sum(int n);

int c_sum(int n) {
    if (n == 1) return 1;
    return n + c_sum(n - 1);
}

int main() {
    for (int n = 1; n <= 10; n++) {
        int res = sum(n);
        int expected = c_sum(n);

        if (res != expected) {
            printf("FAIL n=%d sum=%d expected=%d\n", n, res, expected);
            return 1;
        } else {
            printf("PASS n=%d sum=%d\n", n, res);
        }
    }

    return 0;
}
