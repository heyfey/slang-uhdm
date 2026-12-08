module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [1:0][3:0] m);
  localparam int WB = 2;
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.d(m[1][WB +: BB]));
endmodule
