`define HI 7
interface ifc; logic [7:0] fa; endinterface
module top(output logic [7:0] o);
  ifc ui ();
  assign o = ui.fa[`HI:0];
endmodule
