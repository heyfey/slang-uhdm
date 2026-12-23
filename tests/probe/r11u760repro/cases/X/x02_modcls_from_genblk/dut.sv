module top;
  class cache;
    typedef bit [3:0] size_t;
    size_t m;
  endclass
  if (1) begin : g
    cache l;
    initial l = new;
  end
endmodule
