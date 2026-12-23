module dut #(parameter EXT = 1) (output [1:0] w);
  assign w = {|EXT, &EXT};
endmodule
