module sub #(parameter integer N = 2, parameter integer X = ((N == 2) ? N + 1 : 0) * 2) (output logic [31:0] o);
  assign o = X;
endmodule

module top(output logic [31:0] o);
  sub u0(.o(o));
endmodule
