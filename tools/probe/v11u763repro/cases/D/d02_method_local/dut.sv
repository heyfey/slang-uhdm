package up;
  class q #(type T=int);
  endclass
  class rt;
    typedef q#(int) q_t;
  endclass
  class comp;
    extern function void build();
  endclass
  function void comp::build();
    rt::q_t bq;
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
