interface ifc #(parameter int W = 1) (input logic [W-1:0] d);
endinterface
module dut (input logic [3:0] a);
  localparam int WB = 2;
  localparam int BB = 2;
  ifc #(.W(BB)) i (.d(a[WB +: BB]));
endmodule
