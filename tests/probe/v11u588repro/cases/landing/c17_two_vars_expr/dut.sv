module top;
int m[2][3];
int s;
initial foreach (m[i, j]) s = s + i * j;
endmodule
