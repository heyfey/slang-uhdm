module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0] x);
  wire [2:0] w = P[1][0];
  assign x = w;
endmodule
module top(output logic [2:0] x);
  m u (.x(x));
endmodule
