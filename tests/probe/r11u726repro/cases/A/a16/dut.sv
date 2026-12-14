module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [1:0][2:0][2:0] r);
  for (genvar i = 0; i < 2; i++) begin : g
    assign r[i] = P[i];
  end
endmodule
module top(output logic [1:0][2:0][2:0] r);
  m u (.r(r));
endmodule
