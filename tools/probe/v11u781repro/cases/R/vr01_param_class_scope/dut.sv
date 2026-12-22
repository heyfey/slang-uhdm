package up;
  class res #(type T=int);
  endclass
  class ptypes #(type T=int);
    typedef res#(T) rq_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    ptypes#(int)::rq_t rq;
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
  initial c = new;
endmodule
