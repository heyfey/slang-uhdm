package p;
  class zbase; typedef int unsigned td_t; endclass
  class ader extends zbase;
    extern function td_t get();
  endclass
  function ader::td_t ader::get();
  endfunction
endpackage
module top;
  p::ader h;
  initial h = new;
endmodule
