interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter int N = 2, parameter int P [N]) (ifc.mon m, output logic o);
  localparam int S = $size(P);
  assign o = S[0];
endmodule
module top;
  ifc i ();
  logic o;
endmodule
