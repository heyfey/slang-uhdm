module dut #(parameter EXT = 1) (output [1:0] w);
  assign w = {EXT == 1, 1'b0};
endmodule
