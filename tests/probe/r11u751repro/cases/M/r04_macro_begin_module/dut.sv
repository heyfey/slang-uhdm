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
module top;
  initial begin
    `RB(null)
      $display("x");
    `RE
  end
endmodule
