#define HIGH 1
#define LOW 2
#define BOT 3

int test(int in[], int out[], int len){
    for(int i = 0; i < len; i++){
        out[i] = in[i];
    }
    return 0;
}

int LightHardening_in[];
int LightHardening_out[];
int LightHardening_len; 

int annotation_LightHardening_in[] = {HIGH};
int annotation_LightHardening_out[] = {LOW};
int annotation_LightHardening_len[] = {LOW};

int annotation_variableLen_LightHardening_in;
int annotation_variableLen_LightHardening_out;


void __attribute__((optnone)) LightHardeningEntry(){
    test(LightHardening_in, LightHardening_out, LightHardening_len);
}