module dut #(parameter [3:0] A = 3) (output wire [127:0] w);
  assign (strong0, weak1) w = {A, 1'b0};
endmodule
