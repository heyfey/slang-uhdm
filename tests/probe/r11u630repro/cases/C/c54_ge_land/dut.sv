module dut #(parameter W = 4, parameter EXT = 1) (input a, output [1:0] w);
  assign w = {W >= 4 && EXT, 1'b0};
endmodule
