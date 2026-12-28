module sub #(parameter integer N = 3, parameter integer X = (N > 1) ? ((N > 2) ? N - 2 : N - 1) : 0) (output logic [31:0] o);
  assign o = X;
endmodule

module top(output logic [31:0] o);
  sub u0(.o(o));
endmodule
