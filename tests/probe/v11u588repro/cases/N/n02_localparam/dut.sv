module top;
int arr[4];
int s;
localparam int i = 3;
initial foreach (arr[i]) s = s + i;
endmodule
