// a class property typed by a package typedef; an importing package holds a class that extends the class
package up;
  typedef bit signed [7:0] bs_t;
  class P;
    bs_t m_bits;
  endclass
endpackage
package t;
  import up::*;
  class Q extends P;
  endclass
endpackage
module top;
  import up::*;
  import t::*;
endmodule
