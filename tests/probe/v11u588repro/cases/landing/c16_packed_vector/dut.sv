module top;
logic [3:0] v;
int s;
initial foreach (v[i]) s = s + v[i] + i;
endmodule
