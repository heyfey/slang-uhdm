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
  (output logic [2:0][2:0] r, s);
  c #(.P(P)) k (.r(r));
  c #(P) j (.r(s));
endmodule
module top import rp::*; (output logic [2:0][2:0] r0, r1, r2, r3, r4, s0, s1, s2, s3, s4);
  m u0 (.r(r0), .s(s0));
  m #(.P(TB)) u1 (.r(r1), .s(s1));
  m u2 (.r(r2), .s(s2));
  m #(.P(rp::TB)) u3 (.r(r3), .s(s3));
  m #(.P(TB)) u4 (.r(r4), .s(s4));
endmodule
