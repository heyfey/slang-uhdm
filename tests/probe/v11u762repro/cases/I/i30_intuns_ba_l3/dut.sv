package p;
  class zbase; typedef int unsigned td_t; endclass
  class ymid extends zbase; endclass
  class xmid extends ymid; endclass
  class ader extends xmid;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::ader h;
  initial h = new;
endmodule
