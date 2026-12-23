class res #(type T=int);
endclass
class types;
  typedef res#(int) rq_t;
endclass
package up;
  class comp;
    extern function new();
  endclass
  function comp::new();
    $unit::types::rq_t rq;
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
