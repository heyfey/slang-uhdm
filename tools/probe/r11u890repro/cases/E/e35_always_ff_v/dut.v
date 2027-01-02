module top(input c, input d, output reg q);
  always_ff @(posedge c) q <= d;
endmodule
