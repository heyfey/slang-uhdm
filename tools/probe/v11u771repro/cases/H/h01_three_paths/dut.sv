package up;
  typedef logic signed [63:0] it_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(it_t) tmp;
    end
  endfunction
endpackage
package bp;
  import up::*;
  int j;
endpackage
package xp;
  import up::*;
  int m;
endpackage
package cp;
  import up::*;
  import bp::*;
  import xp::*;
  int k;
endpackage
module top;
endmodule
