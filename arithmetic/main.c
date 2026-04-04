#include <stdio.h>
#include "arithmetic.h"

int main()
{
    int result = add(4, 9);
    printf("%d\n", result);

    result = multiply(3, 10);
    printf("%d\n", result);

    result = square(6);
    printf("%d\n", result);

    return 0;
}