package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class env;
    comp c;
  endclass
endpackage
import ap::*;
module top;
  import up::*;
  env e;
  comp c;
  initial c = new;
endmodule
