module dut #(parameter byte A = -2) (input a, output [8:0] w);
  assign w = {A, 1'b0};
endmodule
