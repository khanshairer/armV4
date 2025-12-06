#include <stdio.h>
#include <stdlib.h>

extern int test(int arr[], int last);

int my_test(int arr[], int last) {
    if (last == 0) return arr[last];
    int m = my_test(arr, last - 1);
    if (m < arr[last]) m = arr[last];
    return m;
}

int test_harness(void)
{
    int arr[20];
    int res, expected;

    for (int i = 0; i < 20; i++) {
        arr[i] = rand() % 20;
        printf("%d\n", arr[i]);
    }

    res = test(arr, 8);          // call your ARM function
    expected = my_test(arr, 8);  // compute correct result in C

    if (res != expected) {
        printf("expected %d, got %d\n", expected, res);
        return 1;
    } else {
        printf("passed test1\n");
    }

    res = test(arr, 16);
    expected = my_test(arr, 16);

    if (res != expected) {
        printf("expected %d, got %d\n", expected, res);
        return 1;
    } else {
        printf("passed test2\n");
    }

    return 0;
}
