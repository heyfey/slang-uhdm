package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [p::W-1:0] word_t;
module top(input logic [7:0] a, output logic [7:0] b);
  word_t x;
  always_comb begin
    x = a;
    b = x;
  end
endmodule
