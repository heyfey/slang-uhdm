module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q = $bits(P);
  assign o = Q;
endmodule
