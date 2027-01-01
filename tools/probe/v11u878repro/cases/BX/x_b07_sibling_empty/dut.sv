module dut_top;
  wire w1, w2, w3;
  xq u1 (nz, w1, w2), u2 (w3, , w2);
endmodule
