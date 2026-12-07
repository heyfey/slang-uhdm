module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q = (1 ? P : 2) + 1;
  assign o = Q;
endmodule
