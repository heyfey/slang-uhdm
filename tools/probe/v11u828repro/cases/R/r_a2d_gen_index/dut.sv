interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter int P [2][2]) (interface m, output logic o);
  assign o = P[0][0][0];
endmodule
module top;
  ifc i ();
  logic o;
endmodule
