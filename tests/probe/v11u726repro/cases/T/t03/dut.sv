package rp;
  localparam bit [1:0][2:0][2:0] TA = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}};
  localparam bit [1:0][2:0][2:0] TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module m import rp::*; #(parameter int S = 1, parameter bit [1:0][2:0][2:0] P = (S == 0) ? TA : TB)
  (output logic [2:0][2:0] r, output logic [2:0] x);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
  assign x = P[0][1];
endmodule
module top import rp::*; (output logic [2:0][2:0] r0, r1, r2, r3, r4, output logic [2:0] x0, x1, x2, x3, x4);
  m u0 (.r(r0), .x(x0));
  m #(.S(0)) u1 (.r(r1), .x(x1));
  m #(.S(1)) u2 (.r(r2), .x(x2));
  m #(.S(0)) u3 (.r(r3), .x(x3));
  m #(.S(5)) u4 (.r(r4), .x(x4));
endmodule
