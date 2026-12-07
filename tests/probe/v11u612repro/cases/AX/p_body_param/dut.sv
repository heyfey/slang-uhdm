module top(output int o);
  localparam int A = 5, B = 3;
  parameter int P = A -> B;
  assign o = P;
endmodule
