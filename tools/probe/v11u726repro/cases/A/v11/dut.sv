package rp;
  localparam bit [2:0] K = 3'b110;
  localparam bit [1:0][2:0][2:0] TM = {{K + 3'b001, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}};
endpackage
module m #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0] x);
  assign x = P[1][2];
endmodule
module top(output logic [2:0] x);
  m #(.P(rp::TM)) u (.x(x));
endmodule
