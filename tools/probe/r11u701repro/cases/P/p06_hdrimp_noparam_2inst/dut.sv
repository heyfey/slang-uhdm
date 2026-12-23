package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 4'h1, b: 4'h2};
endpackage
interface ifc import pk::*; ();
  logic [DEF.a-1:0] x;
  modport m(input x);
endinterface
module leaf(ifc.m p, output logic [3:0] y);
  assign y = p.x;
endmodule
module top(output logic [3:0] y, z);
  ifc i();
  ifc j();
  leaf d(.p(i.m), .y(y));
  leaf e(.p(j.m), .y(z));
endmodule
