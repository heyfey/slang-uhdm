module dut (output int q);
  localparam int P [4] = '{1, 2, 3, 4};
  assign q = P[1];
endmodule
