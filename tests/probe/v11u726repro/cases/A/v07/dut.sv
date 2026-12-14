module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0] x0, x1, x2, x3, x4);
  assign x0 = P[1][0];
  assign x1 = P[0][2];
  assign x2 = P[1][1];
  assign x3 = P[0][0];
  assign x4 = P[1][2];
endmodule
module top(output logic [2:0] a0, a1, a2, a3, a4, b0, b1, b2, b3, b4, c0, c1, c2, c3, c4, d0, d1, d2, d3, d4, e0, e1, e2, e3, e4);
  m u0 (a0, a1, a2, a3, a4);
  m u1 (b0, b1, b2, b3, b4);
  m u2 (c0, c1, c2, c3, c4);
  m u3 (d0, d1, d2, d3, d4);
  m u4 (e0, e1, e2, e3, e4);
endmodule
