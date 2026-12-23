module top;
  if (1) begin : g
    class cache;
      typedef bit [3:0] size_t;
      size_t m;
    endclass
    cache l;
    initial l = new;
  end
endmodule
