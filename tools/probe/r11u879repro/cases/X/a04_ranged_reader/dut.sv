module top(output real o);
  parameter real P = 2.0;
  localparam [7:0] Q = P;
  assign o = Q;
endmodule
