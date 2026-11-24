// no base type: a size cast and a signed'() cast (signed() is INT with a $signed decompile)
module top(output int o);
  typedef enum { A = 8'('d200), B = signed'(4'h5), C = 2'(2) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
