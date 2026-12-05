package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [p::W-1:0] word_t;
module sub(input logic [7:0] a, output logic [7:0] b);
  wire word_t v;
  assign v = a;
  assign b = v;
endmodule
module top(input logic [7:0] a, output logic [7:0] b);
  sub u0(.a(a), .b(b));
endmodule
