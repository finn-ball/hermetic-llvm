#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv) {
    void *ptr = malloc(16);
    if (ptr == NULL) {
        return 1;
    }

    size_t len = argc > 1 ? strlen(argv[1]) : 0;
    free(ptr);
    return len > 1024 ? 2 : 0;
}
