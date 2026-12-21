package p;
  typedef enum {A, B} e_t;
  class cache;
    typedef e_t my_t;
    extern function void upd(my_t n);
  endclass
  function void cache::upd(cache::my_t n);
  endfunction
endpackage
module top;
  p::cache c;
  initial c = new;
endmodule
