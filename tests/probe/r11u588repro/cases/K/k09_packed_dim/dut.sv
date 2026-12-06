module top;
logic [3:0][7:0] arr;
int s;
initial foreach (arr[i]) s = s + i;
endmodule
