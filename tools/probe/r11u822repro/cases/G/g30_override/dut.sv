module m #(parameter int unsigned D = 128, parameter bit [D-1:0] P = D'(1'b1) << 7) (output logic [31:0] o);
  assign o = D;
endmodule
module top (output logic [31:0] o1, output logic [31:0] o2);
  m u1 (.o(o1));
  m #(.P(5)) u2 (.o(o2));
endmodule
