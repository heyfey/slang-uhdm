module top;
int a[4];
initial foreach (a[i]) assert (i < 4) else $error("bad %0d", i);
endmodule
