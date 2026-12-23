package base_pkg;
  class b; endclass
  class g #(type T = int); endclass
endpackage
package p;
  import base_pkg::*;
  class t;
    typedef b q_t[$];
    typedef g#(b) gq_t[$];
    typedef base_pkg::b pq_t[$];
  endclass
  class r;
    static function void f();
      t::q_t all[int];
      t::gq_t gs;
      t::gq_t gall[int];
      t::pq_t ps[string];
      t::q_t one;
      int k;
      k = 0;
    endfunction
    function int h(int n);
      t::q_t tmp[int];
      t::q_t svq;
      return n;
    endfunction
  endclass
endpackage
module top;
  import p::*;
endmodule
