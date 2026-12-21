package up;
  class res #(int W = 1);
    bit [W-1:0] val;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(4) narrow;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class a_env;
    comp c;
  endclass
endpackage
module top;
  ap::a_env a;
  initial a = new;
endmodule
