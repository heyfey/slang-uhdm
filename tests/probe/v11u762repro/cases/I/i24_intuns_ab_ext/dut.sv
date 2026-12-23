package p;
  class abase; typedef int unsigned td_t; endclass
  class zder extends abase;
    extern function td_t get();
  endclass
  function zder::td_t zder::get();
  endfunction
endpackage
module top;
  p::zder h;
  initial h = new;
endmodule
