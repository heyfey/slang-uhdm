module top;
logic [3:0][7:0] pk;
int s;
initial foreach (pk[i, j]) s = s + i + j;
endmodule
