interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter int P [2][2]) (interface m, output logic o);
  assign o = 1'b0;
endmodule
module top;
  ifc i ();
  logic o;
endmodule
