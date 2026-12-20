package p;
  class cache;
    typedef bit [3:0] size_t;
    size_t m;
  endclass
endpackage
module top;
  if (1) begin : g
    p::cache l;
    initial l = new;
  end
endmodule
