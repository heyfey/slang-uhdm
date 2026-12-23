module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0][2:0] r, output logic [2:0] x, output logic [2:0] y);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
  assign x = P[1][0];
  assign y = P[1][0];
endmodule
module top(output logic [2:0][2:0] r, output logic [2:0] x, output logic [2:0] y);
  m u (.r(r), .x(x), .y(y));
endmodule
