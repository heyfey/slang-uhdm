module dut #(parameter [3:0] A = 4'hx) (input a, output [4:0] w);
  assign w = {A, 1'b0};
endmodule
