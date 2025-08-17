#define HIGH 1
#define LOW 2
#define BOT 3

int test(int x, unsigned char a[], unsigned char b[]){
    if(x<16 && x>0){
        int y = a[x];
        int z = b[y];
        int w = b[z];
        return w;
    }
    return 0;
}

int LightHardening_x;
unsigned char LightHardening_a[16];
unsigned char LightHardening_b[256];
int annotation_LightHardening_x[] = {LOW};
int annotation_LightHardening_a[] = {LOW};
int annotation_LightHardening_b[] = {LOW};

void __attribute__((optnone)) LightHardeningEntry(){
    test(LightHardening_x, LightHardening_a, LightHardening_b);
}