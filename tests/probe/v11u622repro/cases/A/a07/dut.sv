module ff2 #(parameter int W = 1) (inout wire [W-1:0] d);
endmodule
module dut (inout wire [3:0] a);
  localparam int WB = 2;
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
