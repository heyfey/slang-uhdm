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
import up::*;
module sub;
  logic a;
endmodule
module top;
  sub s1();
  sub s2();
  comp c;
  initial c = new;
endmodule
