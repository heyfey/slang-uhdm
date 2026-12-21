package p;
  class abase; typedef longint unsigned td_t; endclass
  class zder extends abase;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zder h;
  initial h = new;
endmodule
