package p;
  class abase; typedef int td_t [2]; endclass
  class zder extends abase;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zder h;
  initial h = new;
endmodule
