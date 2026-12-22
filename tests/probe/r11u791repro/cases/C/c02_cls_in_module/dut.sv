// the class stands in a module that imports the home package and an importer; its property is typed by the home's typedef
package up;
  typedef bit signed [7:0] bs_t;
endpackage
package t;
  import up::*;
endpackage
module top;
  import up::*;
  import t::*;
  class P;
    bs_t m_bits;
  endclass
  P h;
endmodule
