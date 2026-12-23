package p;
  class item;
  endclass
  class base;
    typedef shortint unsigned idx_t;
  endclass
  class cache extends base;
    typedef int unsigned size_t;
    typedef item item_h;
    typedef logic [7:0] byte_t;
    extern function void resize(size_t n, byte_t fill = 8'h00);
    extern task load(input item_h it, output size_t got);
    extern function size_t peek(item_h it);
    extern function void seek(idx_t at);
  endclass
  function void cache::resize(cache::size_t n, cache::byte_t fill = 8'h00);
  endfunction
  task cache::load(input cache::item_h it, output cache::size_t got);
    got = 0;
  endtask
  function cache::size_t cache::peek(cache::item_h it);
    return 0;
  endfunction
  function void cache::seek(cache::idx_t at);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
