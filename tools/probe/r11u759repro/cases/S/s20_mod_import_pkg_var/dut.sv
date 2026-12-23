package p;
  class base; endclass
  base b;
  bit found;
endpackage
module top;
  import p::*;
  initial begin b = null; found = 1'b1; end
endmodule
