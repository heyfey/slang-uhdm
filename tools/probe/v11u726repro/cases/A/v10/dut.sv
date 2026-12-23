package rp;
  localparam bit [1:0][2:0][2:0] TM = {{3'b110, 3'b101, 3'b111}, {3{3'b001}}};
endpackage
module m #(parameter bit [1:0][2:0][2:0] P = '0)
  (output logic [2:0] x);
  assign x = P[0][2];
endmodule
module top(output logic [2:0] x);
  m #(.P(rp::TM)) u (.x(x));
endmodule
