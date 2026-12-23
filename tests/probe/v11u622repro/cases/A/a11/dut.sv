module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  localparam bit [7:0] WB = 8'd2;
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
