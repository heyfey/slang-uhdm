module m #(parameter bit [2:0] K = 3'b110, parameter bit [1:0][2:0][2:0] P = {{K, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0] x, output logic [2:0] y);
  assign x = P[1][2];
  assign y = P[1][1];
endmodule
module top(output logic [2:0] x, y);
  m u (.x(x), .y(y));
endmodule
