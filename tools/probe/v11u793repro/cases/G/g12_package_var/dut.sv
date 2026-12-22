package pk;
  class nd #(type T = int);
    nd #(T) nxt;
  endclass
  nd #(int) n;
endpackage
module top;
  import pk::*;
endmodule
