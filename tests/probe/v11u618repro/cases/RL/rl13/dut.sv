module top(output real o);
  parameter bit c = 1;
  parameter real P = c ? 1.5 / 0.0 : 2.5;
  assign o = P;
endmodule
