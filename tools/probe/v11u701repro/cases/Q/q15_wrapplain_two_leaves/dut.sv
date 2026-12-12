package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 4'h1, b: 4'h2};
  localparam s_t ALT = '{a: 4'h3, b: 4'h1};
endpackage
interface ifc import pk::*; #(parameter s_t P = DEF) ();
  logic [P.a-1:0] x;
  modport m(input x);
endinterface
module leaf(ifc.m p, output logic [3:0] y);
  assign y = p.x;
endmodule
module wrap(ifc p, output logic [3:0] y);
  leaf l(.p(p), .y(y));
endmodule
module top(output logic [3:0] y, output logic [3:0] z);
  ifc i();
  wrap w(.p(i), .y(y));
  leaf d(.p(i.m), .y(z));
endmodule
