interface ifc;
  logic v;
  modport mon(input v);
endinterface
module arb #(parameter bit [3:0] P [1:0]) (ifc.mon m, output logic o);
  for (genvar k = 0; k < 2; k++) begin : g
    localparam int E = P[k];
  end
  assign o = 1'b0;
endmodule
module top;
  ifc i ();
  logic o;
endmodule
