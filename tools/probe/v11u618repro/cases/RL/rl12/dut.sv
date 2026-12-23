module top(output real o);
  parameter real P = $ceil(1.5) / 0.0;
  assign o = P;
endmodule
