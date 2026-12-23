package p;
typedef enum {i, j} e_t;
endpackage
module top;
import p::*;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
