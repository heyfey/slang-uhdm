module dut #(parameter int EXT = 1) (output [1:0] w);
  assign w = {EXT == 1, EXT > 4};
endmodule
