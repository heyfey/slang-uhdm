module ff2 #(parameter int W = 1) (input logic [W-1:0] d);
endmodule
module dut (input logic [3:0] a);
  for (genvar i = 0; i < 2; i++) begin : g
    ff2 #(.W(2)) u (.d(a[i*2 +: 2]));
  end
endmodule
