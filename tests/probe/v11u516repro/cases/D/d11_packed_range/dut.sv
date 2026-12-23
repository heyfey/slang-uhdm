module dut(input logic [2:0] i, output int y);
  logic [3:0][7:0] pa;
  assign y = $bits(pa[1:0]);
endmodule
