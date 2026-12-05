package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module sub #(parameter type T = logic)(input T a, output T b);
  assign b = a;
endmodule
module dut(input logic [7:0] a, output logic [7:0] b);
  sub #(.T(word_t)) u(.a(a), .b(b));
endmodule
