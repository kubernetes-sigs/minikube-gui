#include <stdio.h>
#include <string.h>

int main(int argc, char **argv)
{
    if (argc < 3 || strcmp(argv[1], "profile") != 0 || strcmp(argv[2], "list") != 0) {
        fprintf(stderr, "Unexpected minikube command\n");
        return 1;
    }
    puts("{\"valid\":[],\"invalid\":[]}");
    return 0;
}
