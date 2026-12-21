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
  class bc extends comp;
  endclass
endpackage
package cp;
  import up::*;
  import bp::*;
  int k;
endpackage
package dp;
  import up::*;
  import cp::*;
  int m;
endpackage
module top;
  import dp::*;
  bp::bc c;
  initial c = new;
endmodule
