module top(output int o);
  localparam int unsigned A = 5, B = 3;
  localparam int unsigned P = A -> B;
  assign o = P;
endmodule
