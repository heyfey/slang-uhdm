module dut_top #(parameter G = 1);
  wire [3:0] k0, k1, i, o;
  wire [7:0] k2, r;
  if (G) begin : gb
    ax a1 ((* a *) (* b = 2 *) k0, k1, k2);
  end
endmodule
