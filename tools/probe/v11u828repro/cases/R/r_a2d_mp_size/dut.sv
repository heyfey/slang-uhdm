interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter int P [2][2]) (ifc.mon m, output logic o);
  localparam int S = $size(P);
  assign o = S[0];
endmodule
module top;
  ifc i ();
  logic o;
endmodule
