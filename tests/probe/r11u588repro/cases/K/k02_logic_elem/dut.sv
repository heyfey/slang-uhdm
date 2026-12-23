module top;
logic [7:0] arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
