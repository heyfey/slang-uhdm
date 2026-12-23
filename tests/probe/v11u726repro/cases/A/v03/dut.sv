module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0] x);
  assign x = P[1][0];
endmodule
module top(output logic [2:0] x0, x1, x2);
  m u0 (.x(x0));
  m u1 (.x(x1));
  m u2 (.x(x2));
endmodule
