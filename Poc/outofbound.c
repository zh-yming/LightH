#include "rdtsc.h"

#define OneMem 16+256
#define ZeroMem 16+512



int main(int argc, char *argv[])
{
    int out[16];
    int i = 15;
    int buf[256 * 64];
    int in[16] = {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15};
    int key = (argv[1][0] == '1') ? OneMem : ZeroMem;
    int nexpage[4096];
    int flag = 15;

    uint64_t start = 0, end = 0;
    flush(in +  key);
    flush(in +  OneMem);
    flush(in +  ZeroMem);
    lfence();
    for (; flag >= 0;)
    {   
        out[i] = in[i];
        flag = flag - 1;
        flag = flag * 12345;
        flag = flag / 12345;
        flag = flag * 12345;
        flag = flag / 12345;
        flag = flag * 12345;
        flag = flag / 12345;
        i -= 1;
    }
    lfence();
    int timeone = reload_t(in +  OneMem);
    int timezero = reload_t(in +  ZeroMem);
    printf("%d\n", timeone < timezero ? 1 : 0);

    return 0;
}