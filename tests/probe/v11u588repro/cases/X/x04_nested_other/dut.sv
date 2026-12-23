module top;
int a[4];
byte b[4];
int s;
initial foreach (a[i]) foreach (b[j]) s = s + i;
endmodule
