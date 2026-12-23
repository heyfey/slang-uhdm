module dut #(parameter [1:0] A = 1) (input a, output [1:0] w);
  assign w = {A, 1'b0};
endmodule
