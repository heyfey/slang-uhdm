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
module top;
  import cp::*;
  import up::it_t;
  up::comp c;
  it_t v;
  initial begin
    c = new;
    $display(k, v);
  end
endmodule
