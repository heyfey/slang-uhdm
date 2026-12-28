module sub #(parameter integer N = 2) (output logic [31:0] o);
  localparam integer X = (N == 2) ? N - 1 : 5;
  assign o = X;
endmodule

module top(output logic [31:0] o);
  sub u0(.o(o));
endmodule
