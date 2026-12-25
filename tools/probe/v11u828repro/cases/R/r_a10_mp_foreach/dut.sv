interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter int P [1:0]) (ifc.mon m, output logic o);
  always_comb begin o = 0; foreach (P[k]) o ^= P[k][0]; end
endmodule
module top;
  ifc i ();
  logic o;
endmodule
