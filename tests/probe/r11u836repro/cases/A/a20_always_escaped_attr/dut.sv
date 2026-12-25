module top(input clk, input d, output reg q);
  (* \always_ff  = 32'd1 *)
  always @(posedge clk)
    q <= d;
endmodule
