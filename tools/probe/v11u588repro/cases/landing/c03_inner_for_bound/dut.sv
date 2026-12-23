module top;
int a[4];
int s;
initial foreach (a[i]) for (int k = 0; k < i; k++) s = s + k;
endmodule
