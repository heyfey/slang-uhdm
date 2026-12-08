module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [7:0] a);
  localparam int BB = 2;
  ff2 #(.W(2)) u (.d(a[1 +: BB]));
endmodule
