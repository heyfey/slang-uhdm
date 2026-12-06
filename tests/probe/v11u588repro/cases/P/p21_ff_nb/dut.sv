module top(input logic clk);
int arr[4];
int s;
always_ff @(posedge clk) foreach (arr[i]) arr[i] <= i;
endmodule
