`define IN(n) begin u::ro n; n = null; end
`define OUT begin int z; `IN(_x_) `IN(_y_) end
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
    `OUT
    begin int d; d = 1; end
  endfunction
endpackage
module top; endmodule
