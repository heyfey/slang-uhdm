`define IN2 begin u::ro _w_; _w_ = null; end
`define OUT2 begin int z; `IN2 `IN(_y_) end
`define IN(n) begin u::ro n; n = null; end
package u;
  class ro; endclass
endpackage
package p;
  class c;
    extern function new();
  endclass
  function c::new();
    int a;
    begin int b; b = 1; end
    `OUT2
    begin int d; d = 1; end
  endfunction
endpackage
module top; endmodule
