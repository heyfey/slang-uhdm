package up;
  class item;
  endclass
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(item) tmp;
    end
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
