package p;
  class cache;
    typedef logic [7:0] byte_t;
    extern function void f(byte_t n = 8'h00);
  endclass
  function void cache::f(cache::byte_t n = 8'h00);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
