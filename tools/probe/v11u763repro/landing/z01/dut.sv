package p;
  class base;
    typedef int unsigned size_t;
    typedef logic [7:0] byte_t;
  endclass
  class mid extends base;
    typedef bit [3:0] nib_t;
  endclass
  class leaf extends mid;
    extern function new(size_t max_size = 256);
    extern function void put(byte_t b, nib_t n);
    extern task run(input size_t count, output byte_t last);
    extern function int both(size_t a, int b);
  endclass
  function leaf::new(leaf::size_t max_size = 256);
  endfunction
  function void leaf::put(leaf::byte_t b, mid::nib_t n);
  endfunction
  task leaf::run(input mid::size_t count, output base::byte_t last);
    last = 8'h0;
  endtask
  function int leaf::both(leaf::size_t a, int b);
    return b;
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
