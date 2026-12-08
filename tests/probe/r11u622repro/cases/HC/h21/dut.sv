module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [7:0] a);
  localparam int unsigned WB = 2;
  localparam integer BB = 2;
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
