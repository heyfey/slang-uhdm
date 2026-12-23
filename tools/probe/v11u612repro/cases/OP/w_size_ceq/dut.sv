module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = $size({A === B, 1'b0});
  assign o = P;
endmodule
