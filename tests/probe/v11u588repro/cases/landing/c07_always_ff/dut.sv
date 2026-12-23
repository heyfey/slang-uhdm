module top(input logic clk);
int a[4];
int q[4];
always_ff @(posedge clk) foreach (a[i]) q[i] <= a[i] + i;
endmodule
