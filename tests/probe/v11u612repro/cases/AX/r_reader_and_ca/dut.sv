module top(output int o, o2);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q = P + 1;
  assign o = Q;
  assign o2 = P;
endmodule
