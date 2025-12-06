#include <stdio.h>

extern void reverse(int arr[], int n);   // ARM function

// Reference C version
void reverse_c(int arr[], int n) {
    int i = 0;
    int j = n - 1;
    while (i < j) {
        int temp = arr[i];
        arr[i] = arr[j];
        arr[j] = temp;
        i++;
        j--;
    }
}

// Print array
void print_arr(const char* label, int arr[], int n) {
    printf("%s: ", label);
    for (int i = 0; i < n; i++) {
        printf("%d ", arr[i]);
    }
    printf("\n");
}

int main() {
    int arr1[] = {1,2,3,4,5,6,7};
    int arr2[] = {1,2,3,4,5,6,7};

    int n = 7;

    // Show original
    print_arr("Original", arr1, n);

    // Reverse using ARM function
    reverse(arr1, n);

    // Reverse using C version
    reverse_c(arr2, n);

    print_arr("ARM Reverse", arr1, n);
    print_arr("C Reverse", arr2, n);

    // Validate
    for (int i = 0; i < n; i++) {
        if (arr1[i] != arr2[i]) {
            printf("❌ Test FAILED at index %d\n", i);
            return 1;
        }
    }

    printf("✅ Test PASSED!\n");
    return 0;
}
