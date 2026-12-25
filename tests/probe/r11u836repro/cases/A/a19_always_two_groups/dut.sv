module top(input clk, input d, output reg q);
  (* k1 = 1 *)
  (* k2 = 2 *)
  always @(posedge clk)
    q <= d;
endmodule
