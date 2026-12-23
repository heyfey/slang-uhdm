module top;
int a[4];
int s;
initial foreach (a[i]) repeat (i) s = s + 1;
endmodule
