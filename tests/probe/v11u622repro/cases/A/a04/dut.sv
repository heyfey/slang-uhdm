module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module mid #(parameter int WB = 1) (input logic [3:0] a);
  ff2 #(.W(2)) u (.d(a[WB +: 2]));
endmodule
module dut (input logic [3:0] a);
  mid #(.WB(0)) m0 (.a(a));
  mid #(.WB(2)) m1 (.a(a));
endmodule
