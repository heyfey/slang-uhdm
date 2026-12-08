module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module mid #(parameter int WB = 2, parameter int BB = 2) (input logic [7:0] a);
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
module dut (input logic [7:0] a);
  mid #(.WB(1+2), .BB(2)) m (.a(a));
endmodule
