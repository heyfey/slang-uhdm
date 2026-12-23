module c #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module m2 #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  c #(.P(P)) k (.r(r));
endmodule
module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0][2:0] r);
  m2 #(.P(P)) n (.r(r));
endmodule
module top(output logic [2:0][2:0] r);
  m u (.r(r));
endmodule
