package pk;
  parameter real P = 2.0;
endpackage
interface ifc;
  parameter real P = 2.0;
  localparam real Q = P;
  real v;
  assign v = Q;
endinterface
module sub(output real o);
  parameter real P = 1.0;
  localparam real Q = P;
  assign o = Q;
endmodule
module top(output real o, output real o2);
  localparam real K = pk::P;
  ifc i();
  sub u(o2);
  defparam u.P = 5.0;
  assign o = K + i.v;
endmodule
