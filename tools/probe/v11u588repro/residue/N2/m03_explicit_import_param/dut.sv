package p;
parameter int i = 7;
endpackage
module top;
import p::i;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
