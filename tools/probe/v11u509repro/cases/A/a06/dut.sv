module dut (input [1:0] a, output [1:0] o);
generate
  parameter k_p = 1;
  assign o = a + k_p;
endgenerate
endmodule
module top; endmodule
