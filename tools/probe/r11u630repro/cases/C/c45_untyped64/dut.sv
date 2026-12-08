module dut #(parameter A = 64'h1) (input a, output [64:0] w);
  assign w = {A, 1'b0};
endmodule
