package up;
  class node #(type T = int);
    T v;
  endclass
  class types;
    typedef node#(int) q_t;
  endclass
  class comp;
    int m;
    extern function void f();
  endclass
  function void comp::f();
    types::q_t rq;
    rq = null;
    m = 1;
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::comp o;
  initial begin
    o = new;
    o.f();
    $display(ap::k);
  end
endmodule
