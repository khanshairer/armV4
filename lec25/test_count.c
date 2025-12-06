#include <stdio.h>
#include <stdlib.h>
#include <time.h>

extern int count(int *arr, int last, int target);

// Reference C implementation
int c_count(int *arr, int last, int target) {
    if (last < 0) return 0;
    int c = c_count(arr, last - 1, target);
    if (arr[last] == target) c++;
    return c;
}

int main() {
    srand(1);

    int arr[20];

    printf("Generating random test array:\n");
    for (int i = 0; i < 20; i++) {
        arr[i] = rand() % 10;
        printf("%d ", arr[i]);
    }
    printf("\n\n");

    int target = 5;

    printf("Testing count(arr, 8, %d)...\n", target);
    int expected1 = c_count(arr, 8, target);
    int result1   = count(arr, 8, target);

    if (expected1 != result1) {
        printf("FAILED test1: expected %d, got %d\n", expected1, result1);
        return 1;
    }
    printf("PASSED test1 (count in arr[0..8] = %d)\n\n", result1);

    printf("Testing count(arr, 16, %d)...\n", target);
    int expected2 = c_count(arr, 16, target);
    int result2   = count(arr, 16, target);

    if (expected2 != result2) {
        printf("FAILED test2: expected %d, got %d\n", expected2, result2);
        return 1;
    }
    printf("PASSED test2 (count in arr[0..16] = %d)\n\n", result2);

    printf("ALL TESTS PASSED!\n");
    return 0;
}
