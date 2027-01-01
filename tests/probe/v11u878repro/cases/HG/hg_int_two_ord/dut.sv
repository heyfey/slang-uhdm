module dut_top #(parameter P = 2, G = 1) (input a, input c, output q, output r);
  if (G) begin : gb
    hz #4 u1 (q, a, c), u2 (r, a, c);
  end
endmodule
