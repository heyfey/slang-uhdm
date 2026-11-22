package p;
  class c;
    extern function void f;
  endclass
  function void c::f;
    int k = 2;
    begin
      k = 4;
    end
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
