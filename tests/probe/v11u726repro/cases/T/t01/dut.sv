package rp;
  localparam bit [1:0][2:0][2:0] TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module m import rp::*; #(parameter int S = 1, parameter bit [1:0][2:0][2:0] Q = {{3'b001, 3'b001, 3'b001}, {3'b010, 3'b010, 3'b010}}, parameter bit [1:0][2:0][2:0] P = (S == 0) ? Q : TB)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module top import rp::*; (output logic [2:0][2:0] r);
  m #(.Q(TB)) u (.r(r));
endmodule
