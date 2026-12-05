package p;
  parameter int W = 8;
  typedef logic [3:0] n_t;
endpackage
typedef logic [p::W-1:0] word_t;
interface ifc;
  wire word_t d;
endinterface
module top(input word_t a, output word_t b);
  ifc i0();
  assign i0.d = a;
  assign b = i0.d;
endmodule
