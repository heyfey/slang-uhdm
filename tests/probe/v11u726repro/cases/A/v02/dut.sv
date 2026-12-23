module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0] x, output logic [2:0] y);
  assign x = P[1][0];
  assign y = P[1][0];
endmodule
module top(output logic [2:0] x, output logic [2:0] y);
  m u (.x(x), .y(y));
endmodule
