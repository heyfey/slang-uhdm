module dut_top;
  wire w1, w2, w3;
  xq u1 ((* keep *) nz, w1, w2);
endmodule
