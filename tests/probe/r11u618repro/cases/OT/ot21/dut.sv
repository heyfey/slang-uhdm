interface ifc;
  parameter real p = 1.0/0.0;
  real r;
  assign r = p;
endinterface
module top(output real o);
  ifc i();
  assign o = i.r;
endmodule
