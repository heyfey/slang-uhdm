package rp;
  localparam bit [1:0][2:0][2:0] TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module c #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module m2 #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  if (1) begin : gb
    c #(.P(P)) k (.r(r));
  end
endmodule
module m import rp::*; #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0][2:0] r);
  m2 #(.P(P)) n (.r(r));
endmodule
module top import rp::*; (output logic [2:0][2:0] r);
  m #(.P(TB)) u (.r(r));
endmodule
