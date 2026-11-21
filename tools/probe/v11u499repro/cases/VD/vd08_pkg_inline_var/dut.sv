package p;
  enum {A, B} v;
  typedef enum {C, D} e_t;
  e_t w;
endpackage
module top (output int o, output int q);
  assign o = $bits(p::v);
  assign q = $bits(p::w);
endmodule
