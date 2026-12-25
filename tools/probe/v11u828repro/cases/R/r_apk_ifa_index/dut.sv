interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter bit [3:0] P [1:0]) (ifc.mon m [2], output logic o);
  assign o = P[0][0];
endmodule
module top;
  ifc i ();
  logic o;
endmodule
