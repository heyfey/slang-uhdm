module dut #(parameter [1:0] A = 1) (output [2:0] w, output [2:0] v);
  assign w = {A, 1'b0};
  assign v = {A, 1'b1};
endmodule
