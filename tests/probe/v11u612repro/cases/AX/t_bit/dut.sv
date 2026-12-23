module top(output int o);
  localparam bit A = 1, B = 0;
  localparam bit P = A -> B;
  assign o = P;
endmodule
