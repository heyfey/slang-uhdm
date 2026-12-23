package up;
  class types;
    typedef int unsigned cnt_t;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    types::cnt_t n;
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
