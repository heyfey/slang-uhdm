package up;
  typedef int unsigned cnt_t;
  class comp;
    extern function new();
  endclass
  function comp::new();
    up::cnt_t n;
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
