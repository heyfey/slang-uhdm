interface ifc;
  logic v;
  modport mon(input v);
endinterface
package ps; typedef struct { int x; } s_t; endpackage
module arb #(parameter ps::s_t P [2]) (ifc.mon m [2], output logic o);
  assign o = P[0].x[0];
endmodule
module top;
  ifc i ();
  logic o;
endmodule
