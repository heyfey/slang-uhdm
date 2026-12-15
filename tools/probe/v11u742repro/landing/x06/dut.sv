package q;
  parameter int QW = 3;
endpackage
package p;
  import q::*;
  parameter int W = QW + 2;
  typedef logic [W-1:0] t_t;
  typedef logic [q::QW:0] k_t;
  typedef logic [QW-1:0] m_t;
endpackage
module leaf import p::t_t, p::k_t; import p::m_t; (input t_t a, input k_t k, input m_t m, output t_t b);
  assign b = a ^ {1'b0, k} ^ {2'b0, m};
endmodule
module mid import p::*; (input t_t a, input k_t k, input m_t m, output t_t b);
  leaf u (.a(a), .k(k), .m(m), .b(b));
endmodule
module dut import p::*; (input t_t a, input k_t k, input m_t m, output t_t b);
  mid u (.a(a), .k(k), .m(m), .b(b));
endmodule
