package up;
  class res #(type T=int);
  endclass
  class types;
    typedef res#(int) rq_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    types::rq_t rq;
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
package dp;
  import bp::*;
  import up::*;
  int j;
endpackage
module top;
  bp::bc c;
  initial begin
    c = new;
    $display(cp::k, dp::j);
  end
endmodule
