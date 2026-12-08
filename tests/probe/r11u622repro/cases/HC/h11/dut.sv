localparam int WB = 2;
localparam int BB = 2;
module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [7:0] a);
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
