module dut #(parameter [1:0] A = 1) (output [1:0] w, output v);
  assign {w, v} = {A, 1'b0};
endmodule
