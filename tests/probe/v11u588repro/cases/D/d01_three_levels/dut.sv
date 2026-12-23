module top;
int a[2];
int b[2];
int c[2];
int s;
initial foreach (a[i]) foreach (b[j]) foreach (c[i]) s = s + i + j;
endmodule
