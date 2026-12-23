interface ifc; logic [3:0] fa; endinterface
module top(input logic [3:0] wv, output logic o);
  ifc ui [2] ();
  always_comb ui[1].fa[3:0] = wv;
  assign o = ui[1].fa[0];
endmodule
