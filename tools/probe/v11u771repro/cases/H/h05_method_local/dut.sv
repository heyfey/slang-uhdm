package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function void run();
  endclass
  function void comp::run();
    res#(it_t) tmp;
  endfunction
endpackage
package bp;
  import up::*;
  int j;
endpackage
package cp;
  import up::*;
  import bp::*;
  int k;
endpackage
module top;
endmodule
