`define HI 7
interface ifc; logic [7:0] fa; endinterface
module top(input logic [7:0] wv, output logic o);
  ifc ui [2] ();
  assign ui[1].fa[`HI:0] = wv;
  assign o = 1'b0;
endmodule
