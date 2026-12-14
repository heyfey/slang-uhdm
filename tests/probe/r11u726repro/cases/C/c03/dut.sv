module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0][1:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam L = P[1][i][0] + P[1][i][1] + P[1][i][2];
    assign o[i] = L;
  end
endmodule
module top(output logic [2:0][1:0] o);
  m u (.o(o));
endmodule
