module dut #(parameter int A = 1) (output [1:0] w);
  assign w = {A == 1, A > 2};
endmodule
