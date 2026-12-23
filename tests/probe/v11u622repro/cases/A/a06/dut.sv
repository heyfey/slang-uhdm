module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  localparam int BB = 2;
  for (genvar i = 0; i < 2; i++) begin : g
    ff2 #(.W(BB)) u (.d(a[i +: BB]));
  end
endmodule
