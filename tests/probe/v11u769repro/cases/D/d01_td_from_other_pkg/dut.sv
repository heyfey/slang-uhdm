package zp;
  typedef logic signed [63:0] zt_t;
endpackage
package up;
  import zp::*;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(zt_t) tr;
      f = 1;
    end
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
