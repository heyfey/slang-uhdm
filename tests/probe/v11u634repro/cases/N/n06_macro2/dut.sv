`define WW 8
`define HI (`WW-1)
interface ifc; logic [7:0] fa; endinterface
module top(output logic [7:0] o);
  ifc ui [2] ();
  assign o = ui[1].fa[`HI:0];
endmodule
