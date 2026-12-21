package up;
  class res #(type T = int);
    T val;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(int) narrow;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class a_env;
    comp c;
  endclass
endpackage
package cp;
  import up::*;
  class c_env;
    comp e;
  endclass
endpackage
module top;
  cp::c_env a;
  initial a = new;
endmodule
