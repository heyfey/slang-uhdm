package up;
  parameter W = 4096;
  typedef logic signed [W-1:0] bs_t;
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
