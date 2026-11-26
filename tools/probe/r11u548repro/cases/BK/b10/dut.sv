module dut (input logic [7:0] a, output int unsigned w);
  localparam int P = $bits(logic [7:0]) + 1;
  assign w = P + $size(logic [5:0]);
endmodule
