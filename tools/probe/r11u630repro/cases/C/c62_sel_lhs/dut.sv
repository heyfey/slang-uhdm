module dut #(parameter [1:0] A = 1) (output [7:0] w);
  assign w[2:0] = {A, 1'b0};
  assign w[7:3] = '0;
endmodule
