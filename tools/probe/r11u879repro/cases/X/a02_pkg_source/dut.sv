package pk;
  parameter real P = 2.5;
endpackage
module top(output real o);
  localparam real Q = pk::P;
  assign o = Q;
endmodule
