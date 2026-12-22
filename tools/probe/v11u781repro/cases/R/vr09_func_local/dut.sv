package up;
  class res #(type T=int);
  endclass
  class types;
    typedef res#(int) rq_t;
  endclass
  class comp;
    extern function int f();
  endclass
  function int comp::f();
    types::rq_t rq;
    return 0;
  endfunction
endpackage
package bp;
  import up::*;
  class bc extends comp;
  endclass
endpackage
package cp;
  import up::*;
  import bp::*;
  int k;
endpackage
module top;
  import cp::*;
  bp::bc c;
  initial begin
    c = new;
    $display(c.f());
  end
endmodule
