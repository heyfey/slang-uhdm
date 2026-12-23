package p;
  class zbase; typedef logic signed [7:0] td_t; endclass
  class ader extends zbase;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::ader h;
  initial h = new;
endmodule
