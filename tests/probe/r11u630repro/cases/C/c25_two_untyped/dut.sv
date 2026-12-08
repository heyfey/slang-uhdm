module dut #(parameter A = 1, parameter B = 2) (input a, output [63:0] w);
  assign w = {A, B};
endmodule
