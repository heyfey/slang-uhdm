module top(output real o);
  parameter real P = $rtoi(1.5) / 0.0;
  assign o = P;
endmodule
