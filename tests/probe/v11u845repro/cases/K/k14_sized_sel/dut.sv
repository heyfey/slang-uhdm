module sub #(parameter integer N = 1, parameter integer X = (N == 1) ? 8'd3 : N - 1) (output logic [31:0] o);
  assign o = X;
endmodule

module top(output logic [31:0] o);
  sub u0(.o(o));
endmodule
