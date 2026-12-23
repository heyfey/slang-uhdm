package pk;
  class box #(int W = 1); bit [W-1:0] v; endclass
  box #(4) bx;
endpackage
module top;
  import pk::*;
  initial $display("%0d", 1);
endmodule
