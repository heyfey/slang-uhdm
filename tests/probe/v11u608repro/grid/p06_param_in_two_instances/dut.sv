module sub #(parameter int N = 1) (output logic [7:0] o);
  localparam int M = N * 2;
  assign o = M;
endmodule
module top (output logic [7:0] a, b);
  sub #(2) s1(.o(a)); sub #(3) s2(.o(b));
endmodule
