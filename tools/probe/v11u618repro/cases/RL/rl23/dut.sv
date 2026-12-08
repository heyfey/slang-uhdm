module top(output real o);
  parameter real A [2] = '{1.50/0.0, 2.0};
  assign o = A[0];
endmodule
