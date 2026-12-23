`define RD u::ro _l_;
package u;
  class ro; endclass
endpackage
package a;
  class s;
    function void f();
      `RD
      _l_ = null;
    endfunction
  endclass
endpackage
module top; endmodule
