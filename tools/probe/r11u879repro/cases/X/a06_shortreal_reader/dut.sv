module top(output real o);
  parameter real P = 2.0;
  localparam shortreal Q = P;
  assign o = Q;
endmodule
