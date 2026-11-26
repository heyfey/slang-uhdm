module dut (input logic [7:0] a, output int unsigned w, output int unsigned v);
  assign w = $bits(logic [3:0][7:0]);
  assign v = $bits(bit [1:0][2:0][3:0]) + a;
endmodule
