module c #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r, output logic [17:0] w, output logic [8:0] v);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
  assign w = P;
  assign v = P[1];
endmodule
module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0][2:0] r, output logic [17:0] w, output logic [8:0] v);
  c #(.P(P)) k (.r(r), .w(w), .v(v));
endmodule
module top(output logic [2:0][2:0] r, output logic [17:0] w, output logic [8:0] v);
  m u (.r(r), .w(w), .v(v));
endmodule
