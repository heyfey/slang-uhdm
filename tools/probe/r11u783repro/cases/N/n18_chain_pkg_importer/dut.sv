package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(it_t) tmp;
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
  import cp::*;
  int m;
endpackage
module top;
  bp::bc c;
  initial begin
    c = new;
    $display(cp::k, dp::m);
  end
endmodule
