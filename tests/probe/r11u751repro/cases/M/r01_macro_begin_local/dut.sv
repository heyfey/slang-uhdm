`define RB(RO) \
   begin \
     u::ro _l_;\
     _l_ = RO; \
     if (_l_ != null) begin
`define RE \
     end \
   end
package u;
  class ro; endclass
endpackage
package a;
  class s;
    function void f();
      `RB(null)
        $display("x");
      `RE
    endfunction
  endclass
endpackage
module top; endmodule
