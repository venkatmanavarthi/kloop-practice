#include <stdio.h>

/* Prints the greeting the image ships with. */
int main(void) {
    char line[256];
    FILE *f = fopen("/etc/greeting.txt", "r");
    if (!f) { fprintf(stderr, "no greeting\n"); return 1; }
    while (fgets(line, sizeof line, f)) fputs(line, stdout);
    fclose(f);
    return 0;
}
