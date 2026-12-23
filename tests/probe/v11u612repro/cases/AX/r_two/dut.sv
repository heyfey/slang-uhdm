module top(output int o, o2);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q1 = P + 1;
  localparam int Q2 = P * 2;
  assign o = Q1;
  assign o2 = Q2;
endmodule
