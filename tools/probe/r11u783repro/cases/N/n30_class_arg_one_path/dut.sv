package up;
  class item;
  endclass
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(item) tmp;
  endfunction
endpackage
package cp;
  import up::*;
  int k;
endpackage
module top;
  import cp::*;
  up::comp c;
  initial begin
    c = new;
    $display(k);
  end
endmodule
