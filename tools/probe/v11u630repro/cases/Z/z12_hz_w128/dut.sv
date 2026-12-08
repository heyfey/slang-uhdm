module dut #(parameter [3:0] A = 4'hz) (output [127:0] w);
  assign w = {A, 1'b0};
endmodule
