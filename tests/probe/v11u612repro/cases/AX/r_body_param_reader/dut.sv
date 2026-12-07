module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  parameter int Q = P + 1;
  assign o = Q;
endmodule
