module pk (output y, input p, input q);
  assign y = p & q;
endmodule
module dut_top #(parameter G = 1);
  wire w0, w1, w2;
  if (G) begin : gb
    pk u1 ((* keep *) w0, w1, w2);
  end
endmodule
