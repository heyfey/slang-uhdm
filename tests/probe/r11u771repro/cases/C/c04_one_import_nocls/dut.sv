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
  int k;
endpackage
package cp;
  import up::*;
  int j;
endpackage
module top;
  import cp::*;
  up::comp c;
  initial c = new;
endmodule
