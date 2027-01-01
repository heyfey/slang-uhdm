module top(output real o);
  parameter real P = 2.5;
  localparam Q = P;
  assign o = Q;
endmodule
