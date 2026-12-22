package op;
  parameter W = 4096;
endpackage
package up;
  typedef logic signed [op::W-1:0] bs_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(bs_t) tmp;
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
