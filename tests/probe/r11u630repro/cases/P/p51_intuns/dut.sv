module dut #(parameter int unsigned A = 1) (input [1:0] a, output [64:0] w);
  assign w = {A, 1'b0};
endmodule
