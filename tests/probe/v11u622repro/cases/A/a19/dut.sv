module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  localparam shortint WB = 2;
  localparam longint BB = 2;
  ff2 #(.W(BB)) u (.d(a[WB +: BB]));
endmodule
