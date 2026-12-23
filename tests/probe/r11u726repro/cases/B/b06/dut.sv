package rp;
  localparam bit [1:0][2:0][2:0] TA = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}};
  localparam bit [1:0][2:0][2:0] TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module c #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module m #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  c #(.P(P)) k (.r(r));
endmodule
module top import rp::*; (output logic [2:0][2:0] r, s, t);
  m #(.P(TA)) u (.r(r));
  m #(.P(TB)) v (.r(s));
  m #(.P(TA)) w (.r(t));
endmodule
