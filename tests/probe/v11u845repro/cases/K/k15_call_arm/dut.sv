module sub #(parameter integer N = 4, parameter integer X = (N == 1) ? N - 1 : $clog2(N)) (output logic [31:0] o);
  assign o = X;
endmodule

module top(output logic [31:0] o);
  sub u0(.o(o));
endmodule
