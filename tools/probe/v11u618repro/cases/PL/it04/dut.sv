module top(output real o);
  parameter real P = 2.0/0.0;
  parameter real Q = P + 1.0;
  assign o = Q;
endmodule
