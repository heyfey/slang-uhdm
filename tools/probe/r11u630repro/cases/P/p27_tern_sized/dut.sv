module dut #(parameter [1:0] A = 1) (input [1:0] a, output [7:0] w);
  assign w = {A ? 2'd1 : 2'd2, 1'b0};
endmodule
