module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [7:0] a);
  localparam int WB = 2;
  localparam int BB = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int LB = 1;
    ff2 #(.W(BB)) u (.d(a[LB +: BB]));
  end
endmodule
