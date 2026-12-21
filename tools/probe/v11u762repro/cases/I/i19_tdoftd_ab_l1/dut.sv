package p;
  typedef int unsigned pint_t;
  class abase; typedef pint_t td_t; endclass
  class zder extends abase;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zder h;
  initial h = new;
endmodule
