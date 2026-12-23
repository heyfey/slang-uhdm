module top(output real o);
  parameter real p = 2.0/0.0 + 1.0;
  assign o = p;
endmodule
