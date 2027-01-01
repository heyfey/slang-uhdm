module top(output real o);
  parameter real P = 2.5;
  localparam real Q = P;
  assign o = Q;
endmodule
