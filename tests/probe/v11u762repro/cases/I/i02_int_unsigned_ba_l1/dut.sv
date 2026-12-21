package p;
  class zbase; typedef int unsigned td_t; endclass
  class ader extends zbase;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::ader h;
  initial h = new;
endmodule
