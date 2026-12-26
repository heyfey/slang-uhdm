module sub #(parameter [10:0] P = 1 << 5) (output logic [31:0] o);
  assign o = P;
endmodule

module top(output logic [31:0] o1, output logic [31:0] o2);
  sub u1(.o(o1));
  sub #(.P(7)) u2(.o(o2));
endmodule
