module top(input clk, input d, output reg q);
  (* k = 1 *)
  always @(posedge clk)
    q <= d;
endmodule
