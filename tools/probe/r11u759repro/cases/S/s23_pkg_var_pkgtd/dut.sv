package p;
  typedef bit [1:0] m_t;
  typedef enum { A, B } e_t;
  m_t m;
  e_t e;
endpackage
module top;
  initial p::m = 2'b01;
endmodule
