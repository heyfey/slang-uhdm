package p;
typedef int i;
endpackage
module top;
import p::*;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
