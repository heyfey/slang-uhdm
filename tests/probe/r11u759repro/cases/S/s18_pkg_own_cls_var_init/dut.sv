package p;
  class base; endclass
  base b = new;
endpackage
module top;
  initial p::b = null;
endmodule
