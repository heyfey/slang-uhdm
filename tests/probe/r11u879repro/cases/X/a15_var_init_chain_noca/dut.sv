module top(output real o);
  parameter real P = 2.5;
  localparam real Q = P;
  real r = Q;
  initial $display("%f", r);
  assign o = 0.0;
endmodule
