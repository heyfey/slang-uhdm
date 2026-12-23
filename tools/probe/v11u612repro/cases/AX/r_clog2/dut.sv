module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q = $clog2(P + 4);
  assign o = Q;
endmodule
