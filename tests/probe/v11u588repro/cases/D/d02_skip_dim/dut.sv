module top;
int m[4][3];
int s;
initial foreach (m[, j]) s = s + j;
endmodule
