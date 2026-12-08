module dut #(parameter [3:0] A = 1) (output [7:0] w);
  assign w = {A, 4'bx01z};
endmodule
