module top;
int b[4][2];
int s;
initial foreach (b[i]) foreach (b[i][j]) s = s + b[i][j] + j;
endmodule
