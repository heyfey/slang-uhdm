module alu #(parameter int P = 0) (input logic [1:0] x, output logic o);
  assign o = (P != 0) ? (x == 2'd1) : 1'b0;
endmodule
module top (input logic [1:0] x, output logic o1, output logic o2);
  alu #(.P(1)) u1 (.x(x), .o(o1));
  alu u2 (.x(x), .o(o2));
endmodule
