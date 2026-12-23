module dut #(parameter EXT = 1, parameter W = 4) (output [63:0] w);
  assign w = {EXT, W};
endmodule
