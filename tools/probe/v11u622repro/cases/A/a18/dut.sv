module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module mid #(parameter int WB = 1) (input logic [3:0] a);
  ff2 #(.W(2)) u (.d(a[WB +: 2]));
endmodule
module dut (input logic [3:0] a);
  mid m0 (.a(a));
  defparam m0.WB = 2;
endmodule
