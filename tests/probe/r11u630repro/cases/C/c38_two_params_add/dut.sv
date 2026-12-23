module dut #(parameter [1:0] A = 1, parameter [1:0] B = 1) (input a, output [2:0] w);
  assign w = {A + B, 1'b0};
endmodule
