module c #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[0][i];
  end
endmodule
module m #(parameter int W = 1, parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0][2:0] r);
  c #(.P(P)) k (.r(r));
endmodule
module top(output logic [2:0][2:0] a, b, d);
  m u (.r(a));
  m #(.W(2)) v (.r(b));
  m #(.W(3)) w (.r(d));
endmodule
