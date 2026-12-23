package p;
virtual class zcache;
  typedef int unsigned size_t;
  pure virtual function size_t size();
endclass
  class alru extends zcache;
    extern virtual function size_t size();
  endclass
  function alru::size_t alru::size();
    return 3;
  endfunction
endpackage
module top;
  p::alru l;
  initial l = new;
endmodule
