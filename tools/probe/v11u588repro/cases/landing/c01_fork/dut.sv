module top;
int a[4];
int s;
initial foreach (a[i]) fork s = i; join
endmodule
