module top(output real o);
  parameter real P = 2.5;
  localparam real Q = P;
  real r = Q;
  assign o = r;
endmodule
