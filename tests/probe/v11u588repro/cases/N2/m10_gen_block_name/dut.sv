module top;
if (1) begin : i end
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
