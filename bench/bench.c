#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <sys/resource.h>
#include "vm.h"
#include "dynamic.h"

static char prog_fib[]    = {
#include "fib.inc"
};
static char prog_loop[]   = {
#include "loop.inc"
};
static char prog_select[] = {
#include "select.inc"
};
static char prog_ack[]    = {
#include "ack.inc"
};

static double now(void) {
    struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t);
    return t.tv_sec + t.tv_nsec * 1e-9;
}

static void run(const char *name, char *prog, int reps) {
    double best = 1e9; char *rslt = NULL; dyn_int size = 0;
    for (int r = 0; r < reps; ++r) {
        vm_env *env = vm_init(100, 100, 0);
        double t0 = now();
        vm_execute(env, prog, 0);
        double dt = now() - t0;
        if (dt < best) best = dt;
        if (r == 0) {
            char *s = dyn_get_string(vm_get_rslt(env));
            rslt = strndup(s, 30); free(s);
#ifndef NO_SIZE
            size = vm_size(env);
#endif
        }
        vm_free(env);
    }
    printf("%-7s %9.2f ms   vm_size=%6d B   result=%s\n", name, best * 1e3, (int)size, rslt);
    free(rslt);
}

int main(int argc, char **argv) {
    int reps = argc > 1 ? atoi(argv[1]) : 5;
    run("fib",    prog_fib,    reps);
    run("loop",   prog_loop,   reps);
    run("select", prog_select, reps);
    run("ack",    prog_ack,    reps);
    struct rusage ru; getrusage(RUSAGE_SELF, &ru);
    printf("peak RSS: %ld kB\n", ru.ru_maxrss);
    return 0;
}
