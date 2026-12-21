package up;
  class node #(type T = int);
    T v;
  endclass
  typedef class res;
  class types;
    typedef node#(res) q_t;
  endclass
  class res;
    int r;
  endclass
  class comp;
    int m;
    extern function new(string name);
  endclass
  function comp::new(string name);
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
    o = new("a");
    $display(ap::k);
  end
endmodule
