module dut_top #(parameter P = 2) (input a, input c, output q, output r);
  for (genvar i = 0; i < 3; i++) begin : gf
    hz #4 u1 (q, a, c), u2 (r, a, c);
  end
endmodule
