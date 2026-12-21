package p;
  class abase; typedef enum {A0, A1} td_t; endclass
  class zder extends abase;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zder h;
  initial h = new;
endmodule
