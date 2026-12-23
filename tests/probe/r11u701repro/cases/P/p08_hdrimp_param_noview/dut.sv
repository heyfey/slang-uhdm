package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 4'h1, b: 4'h2};
endpackage
interface ifc import pk::*; #(parameter s_t P = DEF) ();
  logic [P.a-1:0] x;
  modport m(input x);
endinterface
module leaf(input logic [3:0] x, output logic [3:0] y);
  assign y = x;
endmodule
module top(output logic [3:0] y);
  ifc i();
  leaf d(.x(i.x), .y(y));
endmodule
