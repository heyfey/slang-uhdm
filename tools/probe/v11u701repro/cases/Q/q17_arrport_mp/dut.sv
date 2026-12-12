package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 4'h1, b: 4'h2};
  localparam s_t ALT = '{a: 4'h3, b: 4'h1};
endpackage
interface ifc import pk::*; #(parameter s_t P = DEF) ();
  logic [P.a-1:0] x;
  modport m(input x);
endinterface
module leaf(ifc.m p [2], output logic [3:0] y);
  assign y = p[0].x ^ p[1].x;
endmodule
module top(output logic [3:0] y);
  ifc i [2] ();
  leaf d(.p(i), .y(y));
endmodule
