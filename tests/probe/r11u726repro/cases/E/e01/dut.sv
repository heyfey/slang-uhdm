module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module top(output logic [2:0][2:0] a, b, c);
  m u (.r(a));
  m #(.P({{3'b001, 3'b010, 3'b011}, {3'b100, 3'b101, 3'b110}})) v (.r(b));
  m #(.P({{3'b111, 3'b110, 3'b101}, {3'b100, 3'b011, 3'b010}})) w (.r(c));
endmodule
