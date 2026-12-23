package rp;
  localparam bit [1:0][2:0][2:0] TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module c #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module m import rp::*; #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [2:0][2:0] r);
  c #(.P(P)) k (.r(r));
endmodule
module top import rp::*; (output logic [2:0][2:0] r0, r1, r2);
  m u0 (.r(r0));
  m #(.P(TB)) u1 (.r(r1));
  m #(.P({{3'b001, 3'b010, 3'b011}, {3'b100, 3'b101, 3'b110}})) u2 (.r(r2));
endmodule
