module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q = -P;
  assign o = Q;
endmodule
