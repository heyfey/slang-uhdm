package zp;
  class q #(type T=int, type U=int);
  endclass
endpackage
package up;
  import zp::*;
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
import up::*;
module top;
  comp c;
  initial c = new;
endmodule
