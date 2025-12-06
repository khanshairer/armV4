#include <stdio.h>
#include <stdlib.h>

extern int max(int arr[], int last);

/* --------------------------------------------------------
   C reference version (for correctness checking)
   -------------------------------------------------------- */
int my_max(int arr[], int last)
{
    if (last == 0) return arr[0];

    int m = my_max(arr, last - 1);
    if (arr[last] > m)
        return arr[last];
    else
        return m;
}

/* --------------------------------------------------------
   Test harness
   -------------------------------------------------------- */
int test_harness(void)
{
    int arr[20];
    int res, expected;

    printf("Generating random test array:\n");

    for (int i = 0; i < 20; i++) {
        arr[i] = rand() % 100;       // easier to see
        printf("%d ", arr[i]);
    }
    printf("\n\n");

    /* ----------- Test #1 ------------ */
    printf("Testing max(arr, 8)...\n");
    res      = max(arr, 8);
    expected = my_max(arr, 8);

    if (res != expected) {
        printf("FAILED: expected %d, got %d\n", expected, res);
        return 1;
    } else {
        printf("PASSED test1 (max of arr[0..8] = %d)\n\n", res);
    }

    /* ----------- Test #2 ------------ */
    printf("Testing max(arr, 16)...\n");
    res      = max(arr, 16);
    expected = my_max(arr, 16);

    if (res != expected) {
        printf("FAILED: expected %d, got %d\n", expected, res);
        return 1;
    } else {
        printf("PASSED test2 (max of arr[0..16] = %d)\n\n", res);
    }

    printf("ALL TESTS PASSED!\n");
    return 0;
}

/* --------------------------------------------------------
   main() — required for arm-linux-gnueabi-gcc
   -------------------------------------------------------- */
int main(void)
{
    return test_harness();
}
