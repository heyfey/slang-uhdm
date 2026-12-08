module top(output real o);
  parameter shortreal p = 1.0/0.0;
  assign o = p;
endmodule
