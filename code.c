#include <stdio.h>

void bubble_sort(long *arr, long n); // assembly function

int main() {
    long n, i;
    printf("Enter number of elements: ");
    scanf("%ld", &n);

    long arr[n];
    printf("Enter %ld elements:\n", n);
    for (i = 0; i < n; i++)
        scanf("%ld", &arr[i]);

    bubble_sort(arr, n);

    printf("Sorted array:\n");
    for (i = 0; i < n; i++)
        printf("%ld ", arr[i]);
    printf("\n");

    return 0;
}