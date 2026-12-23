module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a, input logic s);
  localparam int WB = 2;
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.d(s ? a[WB +: BB] : 2'b0));
endmodule
