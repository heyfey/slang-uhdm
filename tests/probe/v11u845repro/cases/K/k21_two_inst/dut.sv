module sub #(parameter integer N = 2, parameter integer X = (N == 1) ? 0 : N - 1) (output logic [31:0] o);
  assign o = X;
endmodule

module top(output logic [31:0] o);
  logic [31:0] o2;
  sub u0(.o(o));
  sub #(.N(1)) u1(.o(o2));
endmodule
