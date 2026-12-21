package p;
  class base;
    typedef struct packed {logic [3:0] a; logic b;} rec_t;
  endclass
  class leaf extends base;
    extern function void put(rec_t r);
  endclass
  function void leaf::put(base::rec_t r);
  endfunction
endpackage
module top;
  p::leaf l;
  initial l = new;
endmodule
