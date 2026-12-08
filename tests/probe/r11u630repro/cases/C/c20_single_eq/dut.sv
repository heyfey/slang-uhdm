module dut #(parameter [1:0] A = 1) (input a, output [0:0] w);
  assign w = {A == 2'd1};
endmodule
