package pk;
  parameter real P = 1.50 / 0.0;
endpackage
module top(output real o);
  assign o = pk::P;
endmodule
