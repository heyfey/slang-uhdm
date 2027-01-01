module dut_top;
  wire w0, w1, w2, w3, w4, y, p, q;
  wire [1:0] v;
  xq u1 ((* a, b = 1 *) w0, w1, w2);
endmodule
