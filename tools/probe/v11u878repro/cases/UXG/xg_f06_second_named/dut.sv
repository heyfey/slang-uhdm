module dut_top #(parameter G = 1);
  wire w0, w1, w2, w3, w4, y, p, q;
  wire [1:0] v;
  if (G) begin : gb
    xq u1 (w0, w1, w2), u2 (.y(w3), .p(w1), .q(w2));
  end
endmodule
