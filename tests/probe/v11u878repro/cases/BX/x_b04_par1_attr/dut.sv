module dut_top;
  wire w1, w2, w3;
  xq #(1) u1 ((* keep *) nz, w1, w2);
endmodule
