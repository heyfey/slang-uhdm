module top;
int arr[4];
int s;
assign i = 1'b1;
initial foreach (arr[i]) s = s + i;
endmodule
