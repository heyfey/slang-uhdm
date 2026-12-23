package p;
  class zbase; typedef int td_t [2]; endclass
  class ader extends zbase;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::ader h;
  initial h = new;
endmodule
