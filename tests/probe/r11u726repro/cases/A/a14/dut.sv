module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}}, parameter bit E = 1)
  (output logic [2:0][2:0] r);
  if (E) begin : g
    assign r[0] = P[1][0];
  end
endmodule
module top(output logic [2:0][2:0] r);
  m u (.r(r));
endmodule
