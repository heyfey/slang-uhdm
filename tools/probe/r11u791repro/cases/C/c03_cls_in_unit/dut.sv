// the class stands in the compilation unit; its property is typed by a package typedef named by scope
package up;
  typedef bit signed [7:0] bs_t;
endpackage
package t;
  import up::*;
endpackage
class P;
  up::bs_t m_bits;
endclass
module top;
  import up::*;
  import t::*;
  P h;
endmodule
