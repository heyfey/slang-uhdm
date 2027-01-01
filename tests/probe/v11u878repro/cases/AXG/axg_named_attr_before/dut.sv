module dut_top #(parameter G = 1);
  wire [3:0] k0, k1, i, o;
  wire [7:0] k2, r;
  if (G) begin : gb
    ax a1 ((* keep *) .i(k0), .o(k1), .r(k2));
  end
endmodule
