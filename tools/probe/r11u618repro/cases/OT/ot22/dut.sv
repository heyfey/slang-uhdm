package pk;
  parameter real p = 1.0/0.0;
  parameter logic [3:0] q = 10/0;
endpackage
module top(output real o);
  assign o = pk::p + pk::q;
endmodule
