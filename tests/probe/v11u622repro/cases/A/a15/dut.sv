module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  localparam WB = 1 + 1;
  localparam BB = 4 / 2;
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
