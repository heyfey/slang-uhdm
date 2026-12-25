interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter type T = int, parameter T P [2]) (ifc.mon m [2], output logic o);
  assign o = 1'b0;
  localparam T Z = P[0];
endmodule
module top;
  ifc i ();
  logic o;
endmodule
