module top(output real o);
  parameter real P = 2.0;
  localparam real Q = P;
  assign o = Q;
endmodule
