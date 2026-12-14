package rp;
  localparam bit [1:0][2:0][2:0] TA = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}};
  localparam bit [1:0][2:0][2:0] TB = {{3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111}};
endpackage
module m import rp::*; #(parameter int S = 1, parameter bit [1:0][2:0][2:0] P = (S == 0) ? TA : TB)
  (output logic [2:0][2:0] r);
  for (genvar i = 0; i < 3; i++) begin : g
    assign r[i] = P[1][i];
  end
endmodule
module top(output logic [2:0][2:0] a, b, c);
  m #(.S(0)) u (.r(a));
  m v (.r(b));
  m #(.S(0)) w (.r(c));
endmodule
