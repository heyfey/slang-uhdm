module dut #(parameter EXT = 1, parameter W = 4) (output [4:0] w);
  assign w = {&EXT, !EXT, EXT == 1, EXT > W, W >= 4 && EXT};
endmodule
