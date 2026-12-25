interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter int N = 2, parameter int P [N]) (ifc.mon m [2], output logic o);
  assign o = P[0][0];
endmodule
module top;
  ifc i ();
  logic o;
endmodule
