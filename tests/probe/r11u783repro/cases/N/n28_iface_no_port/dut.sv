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
package cp;
  import up::*;
  int k;
endpackage
interface bfm;
  import cp::*;
  logic d;
  initial d = 0;
endinterface
module top;
  bfm b();
  up::comp c;
  initial c = new;
endmodule
