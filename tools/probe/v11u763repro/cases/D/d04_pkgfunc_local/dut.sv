package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  function automatic void pf();
    rt::q_t lq;
  endfunction
endpackage
package ap;
  import up::*;
  int x;
endpackage
module top;
  int y;
  initial y = ap::x;
endmodule
