module top(output real o);
  parameter real P = 1.5e20;
  localparam real Q = P;
  assign o = Q;
endmodule
