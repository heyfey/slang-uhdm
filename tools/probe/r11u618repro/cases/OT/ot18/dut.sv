module top(output real o);
  typedef real r_t;
  parameter r_t p = 1.0/0.0;
  assign o = p;
endmodule
