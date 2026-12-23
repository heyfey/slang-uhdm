program pr #(parameter int W = 2, int V = 3) (input logic [W-1:0] a);
  initial $display("%0d %0d", a, V);
endprogram
module dut (input logic [1:0] a);
  pr u (.a(a));
endmodule
