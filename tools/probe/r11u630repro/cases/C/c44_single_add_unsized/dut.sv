module dut #(parameter [1:0] A = 1) (input a, output [63:0] w);
  assign w = {A + 1};
endmodule
