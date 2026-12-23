module sub #(parameter int P = 1, parameter int Q = 2) (input logic [7:0] x, output logic [3:0][7:0] w);
  assign w = '{P, P + 1, x, Q};
endmodule
module dut (input logic [7:0] x, output logic [3:0][7:0] w1, w2);
  sub #(.P(5)) u1 (.x(x), .w(w1));
  sub #(.P(7), .Q(9)) u2 (.x(x), .w(w2));
endmodule
