module top(output real o);
  parameter P = 1.50 / 0.0;
  parameter real Q = 1.50 + 2.25;
  assign o = P + Q;
endmodule
