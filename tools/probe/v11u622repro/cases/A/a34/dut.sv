module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  localparam int WB = 2;
  ff2 #(.W(2)) u (.d(a[WB[1:0] +: 2]));
endmodule
