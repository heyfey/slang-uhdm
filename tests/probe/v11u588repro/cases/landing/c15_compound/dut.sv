module top;
int a[4];
int s;
initial foreach (a[i]) s += i;
endmodule
