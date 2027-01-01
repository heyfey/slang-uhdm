module top(output real o);
  parameter real P = 2.0;
  localparam integer Q = P;
  assign o = Q;
endmodule
