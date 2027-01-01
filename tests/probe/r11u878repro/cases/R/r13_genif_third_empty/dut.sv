module e(input [3:0] i, output [3:0] o, input [7:0] r);
  assign o = i ^ r[3:0];
endmodule
module top #(parameter G = 1) (input [3:0] k0, output [3:0] k1, output [3:0] k2);
  if (G) begin : g
    e a1 (k0, k1, 8'h1),
      a2 (k1, k2, 8'h2),
      a3 (k2, , 8'h4);
  end
endmodule
