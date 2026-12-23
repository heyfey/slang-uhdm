package pq;
  typedef logic [3:0] w_t;
endpackage
interface ifc import pq::*; ();
  w_t v [2];
  modport m(input v);
endinterface
module leaf(ifc.m p, output logic [3:0] y);
  assign y = p.v[0] ^ p.v[1];
endmodule
module top(output logic [3:0] y);
  ifc i();
  assign i.v[0] = 4'h1; assign i.v[1] = 4'h2;
  leaf l(.p(i), .y(y));
endmodule
