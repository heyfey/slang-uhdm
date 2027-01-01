module cm #(parameter W = 1, V = 2, Z = 3) (output y, input p, input q);
  assign y = p & q;
endmodule
module dut_top #(parameter G = 1);
  wire w0, w1, w2, w3, w4, y, p, q;
  wire [1:0] v;
  if (G) begin : gb
    cm u1 (w0, w1, w2), u2 (w3, w1, w2), u3 (w4, w2, w1);
  end
endmodule
