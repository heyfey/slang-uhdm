module top(output int o);
  localparam int A = 5, B = 3;
  localparam P = A -> B;
  localparam Q = P + 1;
  assign o = Q;
endmodule
