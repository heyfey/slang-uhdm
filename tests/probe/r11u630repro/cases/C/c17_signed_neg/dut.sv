module dut #(parameter int A = -2) (input a, output [32:0] w);
  assign w = {A, 1'b0};
endmodule
